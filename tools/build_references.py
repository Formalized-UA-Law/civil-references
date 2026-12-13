#!/usr/bin/env python3
"""Check the links of the Civil Code to its own anchors, and three references read in words.

Every link of the text to an anchor of the same text is read: the article and
the part its words name, and the article and the part its anchor stands in.
References in words to a part or a point, of the same article or of another,
are checked against the parts and points that article has.

Three references are pinned by their wording: article 1104 names article 1100,
point 17 of the final provisions names the second paragraph of part four of
article 153, and part three of article 153 names part one of the same article.
"""

from __future__ import annotations

import hashlib
import json
import re
import subprocess
import sys
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DEFAULT_CORPUS = ROOT.parent / "source-of-truth"
DEFAULT_SKELETON = ROOT.parent / "skeleton"

CORPUS_COMMIT = "736055ecb1cecf8a1a739a04ae59545ebcbd44fd"
SKELETON_COMMIT = "19efb0127dc0829e390e164e9a661e62ed630a57"
SOURCE_SHA256 = "184b845653f32d17671e1b3c05a9bb6b317c15af107d60e65493cc0f3cc5e195"
NREG = "435-15"
ACT_DIR = "435-15"
SKELETON_SLUG = "435-15"
SKELETON_LEAN = "civil"
EDITION_DATE = "2026-08-05"
EXPECTED_ARTICLES = 1329

HEADING_RE = re.compile(r"^###### Стаття\s+(\d+(?:\s*-\s*\d+)*)\.?\s*(.*)$")
SECTION_RE = re.compile(r"^#{1,5}\s+\S")
LINK_RE = re.compile(r"\[([^\]]*)\]\([^)]*\)")

LIB = "CivilReferences"
TITLE_ON_NEXT_LINE = True
BODY_NOTES = frozenset()

# (line, name, wording on the softened line, the words it must capture, their values)
PINS = [
    (17081, "chequePaymentArticle", r"^оплата чека провадиться у порядку встановленому статтею (\d+) цього кодексу$", ("1100",), (1100,)),
    (20096, "foundingParagraphNamed", r"абзацу (\S+) частини (\S+) статті (\d+) частини першої статті 523", ("другого", "четвертої", "153"), (2, 4, 153)),
    (3153, "foundersLiabilityPartNamed",
     r"^акціонерне товариство несе відповідальність за передбаченими частиною (\S+) цієї статті зобов.?язаннями засновників", ("першою",), (1,)),
    (3150, "foundersLiabilityPart", r"^(\d) засновники акціонерного товариства несуть солідарну відповідальність", ("3",), (3,)),
    (3156, "soleFounderPart", r"^(\d) акціонерне товариство може бути засновано однією особою", ("4",), (4,)),
    (3159, "nextPart", r"^(\d) порядок і строки вчинення дій щодо створення акціонерного товариства", ("5",), (5,)),
    (18326, "notWorkingMinimumWage", r"^(2) у разі каліцтва або іншого ушкодження здоров.?я фізичної особи яка в момент завдання шкоди не працювала розмір відшкодування визначається виходячи з розміру мінімальної заробітної плати$", ("2",), (1195,)),
    (18359, "notWorkingFormerEarnings", r"^(якщо потерпілий на момент завдання йому шкоди не працював) його середньомісячний заробіток дохід обчислюється за його бажанням виходячи з його заробітку до звільнення або звичайного розміру заробітної плати працівника його кваліфікації у цій місцевості", ("якщо потерпілий на момент завдання йому шкоди не працював",), (1197,)),
    (19580, "creditorsClaimsArticleNamed", r"зобов.?язана задовольнити вимоги кредиторів спадкодавця що заявлені відповідно до статті (\d+) цього кодексу", ("1231",), (1231,)),
    (18878, "article1231Title", r"^стаття (1231) спадкування обов.?язку відшкодувати майнову шкоду збитки та моральну шкоду яка була завдана спадкодавцем$", ("1231",), (1231,)),
    (19619, "claimsArticle", r"^стаття (1281) пред.?явлення кредитором спадкодавця вимог до спадкоємців$", ("1281",), (1281,)),
    (1377, "guardianshipException", r"крім випадків встановлених частинами (першою) та (другою) статті 60 цього кодексу", ("першою", "другою"), (1, 2)),
    (1359, "courtGuardianOfIncapable", r"^(1) суд встановлює опіку над фізичною особою у разі визнання її недієздатною", ("1",), (1,)),
    (1362, "courtCuratorOfLimited", r"^(2) суд встановлює піклування над фізичною особою у разі обмеження", ("2",), (2,)),
    (1365, "courtGuardianOfChild", r"^(3) суд встановлює опіку над малолітньою особою", ("3",), (3,)),
    (1368, "courtCuratorOfMinor", r"^(4) суд встановлює піклування над неповнолітньою особою", ("4",), (4,)),
    (20141, "firstPoint221", r"^(22 1) у період дії воєнного стану", ("22 1",), (2201,)),
    (20150, "secondPoint221", r"^(22 1) протягом дії воєнного стану", ("22 1",), (2201,)),
    (5222, "consentToTreatmentFrom", r"яка досягла (чотирнадцяти) років провадиться за її згодою", ("чотирнадцяти",), (14,)),
    (5225, "refusalOfTreatmentBy", r"^4 (повнолітня) дієздатна фізична особа яка усвідомлює значення своїх дій і може керувати ними має право відмовитися від лікування", ("повнолітня",), (18,)),
    (5237, "healthInformationFor", r"^1 (повнолітня) фізична особа має право на достовірну і повну інформацію про стан свого здоров.?я", ("повнолітня",), (18,)),
    (5693, "travelInside", r"яка не досягла (чотирнадцяти) років має право пересуватися по території україни лише за згодою батьків усиновлювачів (опікунів)", ("чотирнадцяти", "опікунів"), (14,)),
    (5702, "travelAbroad", r"яка не досягла (шістнадцяти) років має право на виїзд за межі україни лише за згодою батьків усиновлювачів (піклувальників)", ("шістнадцяти", "піклувальників"), (16,)),
    (20057, "quarantineExtends", r"строки визначені статтями (257) (258) (362) (559) (681) (728) (786) (1293) цього кодексу продовжуються", ("257", "258", "362", "559", "681", "728", "786", "1293"), (257, 258, 362, 559, 681, 728, 786, 1293)),
    (13841, "contractorLimitation", r"застосовується позовна давність в (один) рік а щодо будівель і споруд (три) роки", ("один", "три"), (863,)),
    (17102, "chequeLimitation", r"^2 до вимог чекодержателя про оплату чека застосовується позовна давність в (один) рік", ("один",), (1106,)),
    (10049, "trustRightsReferTo", r"може скористатися правами визначеними частиною (другою) цієї статті", ("другою",), (2,)),
    (4838, "limitationStartsForMinor", r"^4 у разі порушення цивільного права або інтересу (неповнолітньої особи) позовна давність", ("неповнолітньої особи",), (261,)),
    (19373, "dependantIs", r"утриманцем вважається (неповнолітня або непрацездатна особа)", ("неповнолітня або непрацездатна особа",), (1265,)),
    (19472, "heirDeemedNotAccepted", r"не подав заяву про прийняття спадщини він (вважається таким що не прийняв її)$", ("вважається таким що не прийняв її",), (1272,)),
    (19421, "heirDeemedAccepted", r"(вважається таким що прийняв спадщину) якщо протягом строку", ("вважається таким що прийняв спадщину",), (1268,)),
    (4028, "writtenBetweenEntities", r"^1 (правочини між юридичними особами)$", ("правочини між юридичними особами",), (1,)),
    (4031, "writtenWithEntity", r"^2 правочини між фізичною та юридичною особою (крім правочинів передбачених частиною першою статті 206) цього кодексу", ("крім правочинів передбачених частиною першою статті 206",), (2,)),
    (20396, "leasingPointSaysCreditor", r"пункту 30 цього розділу (кредитор) у рішенні про відмову зазначає", ("кредитор",), (32,)),
    (6437, "sharesAreEqual", r"^1 частки у праві спільної часткової власності (вважаються рівними) якщо інше не встановлено за домовленістю співвласників або законом$", ("вважаються рівними",), (1,)),
    (6440, "sharesByContribution", r"не встановлений за домовленістю співвласників або законом він (визначається з урахуванням вкладу)", ("визначається з урахуванням вкладу",), (2,)),
    (2886, "partnershipGoesOnUnless", r"товариство може продовжити свою діяльність (якщо інше не встановлено) засновницьким договором", ("якщо інше не встановлено",), (129,)),
    (2916, "partnershipGoesOnIf", r"товариство може продовжити свою діяльність (якщо це передбачено) засновницьким договором", ("якщо це передбачено",), (132,)),
    (8657, "indicationArises", r"(виникає з дати державної реєстрації) цього права", ("виникає з дати державної реєстрації",), (501,)),
    (8693, "indicationIsValid", r"(є чинним з дати наступної за датою державної реєстрації)", ("є чинним з дати наступної за датою державної реєстрації",), (504,)),
    (2964, "contributorsCap", r"^3 сукупний розмір вкладів вкладників не повинен перевищувати (п.?ятдесяти) відсотків складеного капіталу (повного товариства)$", ("п'ятдесяти", "повного товариства"), (50,)),
    (2598, "creditorMonthFrom", r"протягом (місяця) з дати (коли він дізнався або мав дізнатися про таку відмову)", ("місяця", "коли він дізнався або мав дізнатися про таку відмову"), (3,)),
    (2607, "creditorMonthAfter", r"у (місячний) строк (після одержання повідомлення про повну або часткову відмову)", ("місячний", "після одержання повідомлення про повну або часткову відмову"), (5,)),
    (5963, "reworkerGetsNothing", r"^2 особа яка самочинно переробила чужу річ (не набуває право власності на нову річ)", ("не набуває право власності на нову річ",), (2,)),
    (5969, "reworkerGetsTheThing", r"(право власності на нову річ набуває за її бажанням особа яка здійснила таку переробку)", ("право власності на нову річ набуває за її бажанням особа яка здійснила таку переробку",), (4,)),
    (7229, "servitudeNonUseYears", r"^5 невикористання сервітуту протягом (трьох) років підряд$", ("трьох",), (3,)),
    (7208, "familyAbsenceYears", r"без поважних причин понад (один) рік", ("один",), (1,)),
    (13712, "repairByDefault", r"або (виправити їх за свій рахунок з правом на відшкодування своїх витрат) на виправлення", ("виправити їх за свій рахунок з правом на відшкодування своїх витрат",), (852,)),
    (13793, "repairIfContract", r"^3 відшкодування своїх витрат на усунення недоліків (якщо право замовника усувати їх встановлено договором)$", ("якщо право замовника усувати їх встановлено договором",), (858,)),
    (14474, "carriersByAgreement", r"що здійснюють мультимодальні перевезення (визначаються за домовленістю між ними)$", ("визначаються за домовленістю між ними",), (2,)),
    (14477, "carriersByLaw", r"що здійснюють мультимодальні перевезення перевезення пасажирів (визначаються законом україни про мультимодальні перевезення)", ("визначаються законом україни про мультимодальні перевезення",), (3,)),
    (16376, "mistakenFundsReferTo", r"підлягають поверненню відповідно до статті (388) цього кодексу$", ("388",), (388,)),
    (6899, "article388IsAbout", r"стаття (388) (право власника на витребування майна від добросовісного набувача)", ("388", "право власника на витребування майна від добросовісного набувача"), (388,)),
    (17696, "rewardNoticeMustName", r"мають бути визначені завдання (строк) та місце його виконання", ("строк",), (1144,)),
    (17708, "rewardTermMayBeSet", r"для виконання завдання (може бути встановлений строк)", ("може бути встановлений строк",), (1146,)),
    (14606, "claimIsPossible", r"(можливим є пред.?явлення йому претензії)", ("можливим є пред'явлення йому претензії",), (1,)),
    (14612, "suitAfterClaim", r"^2 позов до перевізника може бути пред.?явлений .* (у разі повної або часткової відмови перевізника задовольнити претензію або неодержання від перевізника відповіді) у (місячний) строк", ("у разі повної або часткової відмови перевізника задовольнити претензію або неодержання від перевізника відповіді", "місячний"), (2,)),
    (8960, "onDemandDays", r"у (семиденний) строк", ("семиденний",), (7,)),
    (16103, "loanOnDemandDays", r"протягом (тридцяти) днів від дня пред.?явлення позикодавцем вимоги", ("тридцяти",), (30,)),
    (15965, "settlorBankrupt", r"у разі визнання (установника управління) банкрутом", ("установника управління",), (1040,)),
    (16028, "settlorBankruptInList", r"^8 визнання (фізичної особи установника управління) банкрутом$", ("фізичної особи установника управління",), (1044,)),
]
# (name, wording on the softened line, the lines that must have it and no other)
GUARDS = [
    ("articles1099to1101", r"^стаття 1(?:099|100|101)\b", []),
]

EXPECTED_COUNTS = {'reference': 262, 'selfReference': 135, 'pin': 61}
EXPECTED_TALLIES = {'byKind': {'article': 139, 'bareArticle': 28, 'other': 26, 'part': 64, 'point': 5},
 'notInForce': [[3000, 1470000]],
 'anchorMissing': [],
 'anchorElsewhere': [[19076, 12420000, 12410000]],
 'partElsewhere': [],
 'selfChecked': 135,
 'selfMissing': [],
 'duplicatePoints': []}

EXTRA_LEAN = [
    "/-- The obligations of the founders stand in part three of article 153, and the same part",
    "speaks of «part one of this article». -/",
    "theorem founders_liability_names_another_part : foundersLiabilityPart ≠ foundersLiabilityPartNamed := by",
    "  decide",
    "",
    "/-- Two articles say how to count the earnings of a victim who was not working: 1195 and 1197. -/",
    "theorem not_working_victim_is_named_twice : notWorkingMinimumWage = [1195] ∧ notWorkingFormerEarnings = [1197] := by",
    "  decide",
    "",
    "/-- Article 1277 speaks of claims «filed under article 1231»; the article on how a creditor",
    "files claims is 1281. -/",
    "theorem creditors_claims_article_differs : creditorsClaimsArticleNamed = article1231Title ∧ creditorsClaimsArticleNamed ≠ claimsArticle := by",
    "  decide",
    "",
    "/-- Article 61 excepts «parts one and two» of article 60; the court cases about children stand",
    "in its parts three and four. -/",
    "theorem exception_points_to_the_adult_parts :",
    "    guardianshipException = courtGuardianOfIncapable ++ courtCuratorOfLimited ∧",
    "      (courtGuardianOfChild ++ courtCuratorOfMinor).all (fun p => !guardianshipException.contains p) = true := by",
    "  decide",
    "",
    "/-- Two points of the final provisions carry the number 22-1. -/",
    "theorem two_points_22_1 : firstPoint221 = secondPoint221 := by",
    "  decide",
    "",
    "/-- Consent to treatment from fourteen; refusal and information for an adult. -/",
    "theorem consent_comes_before_refusal :",
    "    (consentToTreatmentFrom.zip (refusalOfTreatmentBy ++ healthInformationFor)).all (fun p => decide (p.1 < p.2)) = true := by",
    "  decide",
    "",
    "/-- The quarantine point extends eight articles; the one-year periods of articles 863 and 1106",
    "are not among them. -/",
    "theorem quarantine_list_leaves_two_out :",
    "    (contractorLimitation ++ chequeLimitation).all (fun a => !quarantineExtends.contains a) = true := by",
    "  decide",
    "",
    "/-- The wordings of the remaining second-pass findings stand as pinned. -/",
    "theorem second_pass_wordings :",
    "    travelInside = [14] ∧ travelAbroad = [16] ∧ trustRightsReferTo = [2] ∧ limitationStartsForMinor = [261] ∧ dependantIs = [1265] ∧",
    "      heirDeemedNotAccepted = [1272] ∧ heirDeemedAccepted = [1268] ∧ writtenBetweenEntities = [1] ∧ writtenWithEntity = [2] ∧",
    "      leasingPointSaysCreditor = [32] := by",
    "  decide",
    "",
    "/-- The general term for an obligation on demand is seven days; a loan on demand has thirty. -/",
    "theorem loan_term_is_longer_than_the_general :",
    "    (onDemandDays.zip loanOnDemandDays).all (fun p => decide (p.1 < p.2)) = true := by",
    "  decide",
    "",
    "/-- One year of absence ends a family member's right of use; three years of non-use end a",
    "servitude in the same chapter. -/",
    "theorem family_right_ends_sooner :",
    "    (familyAbsenceYears.zip servitudeNonUseYears).all (fun p => decide (p.1 < p.2)) = true := by",
    "  decide",
    "",
    "/-- Pairs of wordings that give two results for one case, as read line by line. -/",
    "theorem linear_read_pairs :",
    "    sharesAreEqual = [1] ∧ sharesByContribution = [2] ∧ partnershipGoesOnUnless = [129] ∧ partnershipGoesOnIf = [132] ∧",
    "      indicationArises = [501] ∧ indicationIsValid = [504] ∧ creditorMonthFrom = [3] ∧ creditorMonthAfter = [5] ∧",
    "      reworkerGetsNothing = [2] ∧ reworkerGetsTheThing = [4] ∧ repairByDefault = [852] ∧ repairIfContract = [858] ∧",
    "      carriersByAgreement = [2] ∧ carriersByLaw = [3] ∧ rewardNoticeMustName = [1144] ∧ rewardTermMayBeSet = [1146] ∧",
    "      claimIsPossible = [1] ∧ suitAfterClaim = [2] ∧ settlorBankrupt = [1040] ∧ settlorBankruptInList = [1044] := by",
    "  decide",
    "",
    "/-- Article 1062 sends to article 388, whose title speaks of recovery from a good-faith acquirer;",
    "article 135 caps the contributions by the capital of a «повне товариство». -/",
    "theorem two_misdirected_wordings : mistakenFundsReferTo = article388IsAbout ∧ contributorsCap = [50] := by",
    "  decide",
    "",
]


ANCHOR_RE = re.compile(r'^<a id="n(\d+)"></a>\s*$')
INNER_RE = re.compile(r"\[([^\]]*)\]\(#n(\d+)\)")
STRUCK_NOTE_RE = re.compile(r"^> \{Стат(?:тю|ті|тя) (\d+(?:\s*-\s*\d+)*) (?:виключено|втратила чинність)")
STRUCK_TITLE_RE = re.compile(r"виключено|втратил[аи] чинність")
ARTICLE_IN_TEXT_RE = re.compile(r"стат\S+ (\d+(?:-\d+)*)")
BARE_RE = re.compile(r"^\d+(?:-\d+)*$")
PART_WORD_RE = re.compile(r"^(?:частин|пункт|підпункт|абзац|реченн)")
PART_NAMED_RE = re.compile(r"частин\S* ([а-яіїєґ']+)")
PART_AT_RE = re.compile(r"^(\d+)\\?\. ")
POINT_LABEL_RE = re.compile(r"^(\d+(?:-\d+)?)\\?\) ")
POINT_AT_RE = re.compile(r"^(?:\d+(?:-\d+)?\\?\)|[а-яіїєґ](?:-\d+)?\\?\)|\\?- |\*\*примітк|примітк)", re.I)
ORDINALS = {
    "перш": 1, "друг": 2, "трет": 3, "четверт": 4, "п'ят": 5, "шост": 6, "сьом": 7, "восьм": 8,
    "дев'ят": 9, "десят": 10, "одинадцят": 11, "дванадцят": 12, "тринадцят": 13, "чотирнадцят": 14,
    "п'ятнадцят": 15, "шістнадцят": 16, "сімнадцят": 17, "вісімнадцят": 18, "дев'ятнадцят": 19, "двадцят": 20,
}


def ordinal_of(word: str) -> int | None:
    for stem in sorted(ORDINALS, key=len, reverse=True):
        if word.startswith(stem) and len(word) - len(stem) <= 3:
            return ORDINALS[stem]
    return None


def lowered(text: str) -> str:
    text = text.replace("’", "'").replace("‘", "'").replace("ʼ", "'").replace("`", "'").replace("\\", "")
    return re.sub(r"\s+", " ", text).strip().lower()


def split_token(token: str, known: set) -> tuple | None:
    """«41-1» is an article, «39-41» is a run of articles: the headings decide. None: neither."""
    whole = tuple(int(piece) for piece in token.split("-"))
    if whole in known:
        return whole, whole
    runs = [(whole[:cut], whole[cut:]) for cut in range(1, len(whole))]
    runs = [(a, b) for a, b in runs if a in known and b in known and a < b]
    if len(runs) == 1:
        return runs[0]
    return None


def walk_references(lines: list[str], title_on_next_line: bool, body_notes: frozenset = frozenset()) -> dict:
    """Every link of the text to an anchor of the same text: the article and the part its words
    name, and the article and the part its anchor stands in.

    A part is the number a paragraph starts with («2. …»). In an article that numbers no
    paragraph, it is the count of paragraphs, without the points of a list and without notes."""
    headings: list[dict] = []
    anchors: dict[int, dict] = {}
    links: list[dict] = []
    struck_notes: set = set()
    article: dict | None = None
    seen: dict = defaultdict(int)
    pending: list[int] = []
    skip_title = False
    struck_block = False
    self_refs: list[dict] = []
    duplicates: list[dict] = []
    for line_no, line in enumerate(lines, 1):
        opening = "/\\*" in line
        closing = "\\*/" in line
        inside = struck_block or opening
        struck_block = inside and not closing
        anchor = ANCHOR_RE.match(line)
        if anchor:
            pending.append(int(anchor.group(1)))
            continue
        if not line.strip():
            continue
        heading = HEADING_RE.match(line)
        note = line.lstrip().startswith(">") and line_no not in body_notes
        text = line.lstrip("> ") if line_no in body_notes else line
        if heading:
            key = parse_key(heading.group(1))
            seen[key] += 1
            title = heading.group(2).strip()
            article = {
                "key": key, "code": code_of(key), "line": line_no, "headingOrdinal": seen[key],
                "excluded": bool(STRUCK_TITLE_RE.search(title.lower())),
                "numbered": False, "paragraphs": 0, "part": 0, "anchors": [],
                "points": defaultdict(set), "pending": [], "list": set(),
            }
            headings.append(article)
            skip_title = title_on_next_line and not title
            if title and not title_on_next_line:
                article["paragraphs"] = 1
                article["part"] = 1
        elif SECTION_RE.match(line):
            article = None
        struck = STRUCK_NOTE_RE.match(line)
        if struck:
            struck_notes.add(parse_key(struck.group(1)))
        if article is not None and not heading and not note and not inside:
            if skip_title:
                skip_title = False
            else:
                numbered = PART_AT_RE.match(text)
                if numbered:
                    article["numbered"] = True
                    article["part"] = int(numbered.group(1))
                elif not POINT_AT_RE.match(lowered(text)):
                    article["paragraphs"] += 1
                    if not article["numbered"]:
                        article["part"] = article["paragraphs"]
                label = POINT_LABEL_RE.match(text)
                if label and label.group(1) == "1":
                    article["list"] = set()
                if label:
                    if label.group(1) in article["list"]:
                        duplicates.append({"line": line_no, "article": article["code"], "part": article["part"], "point": label.group(1)})
                    article["points"][article["part"]].add(label.group(1))
                    article["list"].add(label.group(1))
                article["pending"].append((line_no, article["part"], lowered(INNER_RE.sub(r"\1", text))))
        for number in pending:
            if number in anchors:
                raise ParseError(f"line {line_no}: anchor n{number} twice")
            anchors[number] = {
                "line": line_no,
                "code": article["code"] if article else 0,
                "kind": "heading" if heading else "note" if note else "body",
                "struck": code_of(parse_key(struck.group(1))) if struck else 0,
                "part": article["part"] if article and not note else 0,
                "article": article,
            }
        pending = []
        if note or heading or inside:
            continue
        for found in INNER_RE.finditer(line):
            links.append({"line": line_no, "from": article["code"] if article else 0, "text": found.group(1), "anchor": int(found.group(2))})
    in_force = {h["key"] for h in headings if not h["excluded"]}
    known = {h["key"] for h in headings}
    references = [reference_of(link, anchors, known, in_force, struck_notes) for link in links]
    by_key = {h["key"]: h for h in headings if not h["excluded"]}
    for h in headings:
        for line_no, part, text in h["pending"]:
            if h["numbered"]:
                self_refs.extend(self_references(h, line_no, part, text))
            self_refs.extend(cross_references(h, line_no, text, by_key))
    for h in headings:
        h["parts"] = sorted(k for k in h["points"] if k) if h["numbered"] else []
        del h["anchors"], h["part"], h["points"], h["pending"], h["list"]
    return {
        "headings": headings, "struckNotes": sorted(code_of(k) for k in struck_notes),
        "references": references, "selfReferences": self_refs, "duplicatePoints": duplicates,
    }


ORD = "(?:" + "|".join(sorted(ORDINALS, key=len, reverse=True)) + r")[а-яіїєґ']{0,3}"
SELF_PARTS_RE = re.compile(r"частин[а-яіїє]* ((?:" + ORD + r"(?:, | і | та | або | - )?)+) цієї статті")
SELF_POINTS_RE = re.compile(r"пункт[а-яіїє]* ((?:\d+(?:-\d+)?(?:, | і | та | або | - )?)+) (?:частини (" + ORD + r") цієї статті|цієї частини)")


def self_references(article: dict, line_no: int, part: int, text: str) -> list[dict]:
    """«частиною другою цієї статті», «пунктом 2 частини першої цієї статті», «пунктами 1, 4 цієї
    частини»: does the article have that part, does the part have that point."""
    found: list[dict] = []
    parts = {k for k in article["points"] if k} | {p for _, p, _ in article["pending"] if p}
    for match in SELF_PARTS_RE.finditer(text):
        for word in re.split(r", | і | та | або | - ", match.group(1).strip()):
            number = ordinal_of(word)
            found.append({"line": line_no, "article": article["code"], "kind": "part", "part": number or 0,
                          "point": "", "exists": bool(number) and number in parts})
    for match in SELF_POINTS_RE.finditer(text):
        target = ordinal_of(match.group(2)) if match.group(2) else part
        labels = article["points"].get(target or 0, set())
        for piece in re.split(r", | і | та | або ", match.group(1).strip()):
            for label in resolve_labels(piece.strip(), labels):
                found.append({"line": line_no, "article": article["code"], "kind": "point", "part": target or 0,
                              "point": label, "exists": label in labels})
    return found


CROSS_PARTS_RE = re.compile(r"частин[а-яіїє]* ((?:" + ORD + r"(?:, | і | та | або | - )?)+) статті (\d+(?:-\d+)*) цього кодексу")
CROSS_POINTS_RE = re.compile(r"пункт[а-яіїє]* ((?:\d+(?:-\d+)?(?:, | і | та | або | - )?)+) частини (" + ORD + r") статті (\d+(?:-\d+)*) цього кодексу")


def cross_references(article: dict, line_no: int, text: str, by_key: dict) -> list[dict]:
    """«частиною третьою статті 545 цього Кодексу», «пунктом 5 частини шостої статті 100 цього
    Кодексу»: does the article named have that part, does the part have that point. Only for
    an article in force that numbers its parts."""
    found: list[dict] = []
    for match in CROSS_PARTS_RE.finditer(text):
        target = by_key.get(tuple(int(piece) for piece in match.group(2).split("-")))
        if not target or not target["numbered"]:
            continue
        parts = {k for k in target["points"] if k} | {p for _, p, _ in target["pending"] if p}
        for word in re.split(r", | і | та | або | - ", match.group(1).strip()):
            number = ordinal_of(word)
            found.append({"line": line_no, "article": article["code"], "kind": "crossPart", "part": number or 0,
                          "point": "", "exists": bool(number) and number in parts})
    for match in CROSS_POINTS_RE.finditer(text):
        target = by_key.get(tuple(int(piece) for piece in match.group(3).split("-")))
        if not target or not target["numbered"]:
            continue
        number = ordinal_of(match.group(2)) or 0
        labels = target["points"].get(number, set())
        for piece in re.split(r", | і | та | або ", match.group(1).strip()):
            for label in resolve_labels(piece.strip(), labels):
                found.append({"line": line_no, "article": article["code"], "kind": "crossPoint", "part": number,
                              "point": label, "exists": label in labels})
    return found


def resolve_labels(piece: str, labels: set) -> list[str]:
    """«4-1» is a point if the part has it; otherwise «1-3» is a run and its two ends are checked."""
    piece = piece.replace(" - ", "-")
    if piece in labels or "-" not in piece:
        return [piece]
    ends = piece.split("-")
    if len(ends) == 2 and int(ends[0]) < int(ends[1]):
        return ends
    return [piece]


def reference_of(link: dict, anchors: dict, known: set, in_force: set, struck_notes: set) -> dict:
    plain = lowered(link["text"])
    at = anchors.get(link["anchor"])
    record = {
        "line": link["line"], "from": link["from"], "text": link["text"], "anchor": link["anchor"],
        "kind": "other", "named": 0, "namedHigh": 0, "state": "none",
        "anchorLine": at["line"] if at else 0, "anchorAt": at["code"] if at else 0,
        "anchorKind": at["kind"] if at else "missing", "anchorStruck": at["struck"] if at else 0,
        "partNamed": 0, "partAt": at["part"] if at else 0,
        "partsNumbered": bool(at and at["article"] and at["article"]["numbered"]),
    }
    token = None
    in_text = ARTICLE_IN_TEXT_RE.findall(plain.replace(" - ", "-"))
    bare = plain.replace(" ", "")
    if len(in_text) == 1:
        record["kind"], token = "article", in_text[0]
    elif len(in_text) > 1:
        record["kind"] = "several"
    elif BARE_RE.match(bare):
        if at and (at["kind"] == "heading" or at["struck"]):
            record["kind"], token = "bareArticle", bare
        else:
            record["kind"] = "point"
    elif PART_WORD_RE.match(plain):
        record["kind"] = "part"
    if token is not None:
        whole = tuple(int(piece) for piece in token.split("-"))
        run = split_token(token, known | struck_notes)
        lo, hi = run if run else (whole, whole)
        if len(lo) > 3 or len(hi) > 3:
            raise ParseError(f"line {link['line']}: article token {token}")
        record["named"], record["namedHigh"] = code_of(lo), code_of(hi)
        states = ["inForce" if k in in_force else "excluded" if (k in known or k in struck_notes) else "absent" for k in (lo, hi)]
        record["state"] = states[0] if states[0] != "inForce" else states[1]
    named_parts = PART_NAMED_RE.findall(plain)
    before_article = plain.split("стат")[0]
    if len(named_parts) == 1 and plain.startswith("частин") and not re.search(r"\d| - |,| і | та ", before_article):
        record["partNamed"] = ordinal_of(named_parts[0]) or 0
    return record


def reference_tallies(references: list[dict], self_refs: list[dict], duplicates: list[dict]) -> dict:
    by_kind: dict[str, int] = defaultdict(int)
    for r in references:
        by_kind[r["kind"]] += 1
    numbered = [r for r in references if r["kind"] in ("article", "bareArticle")]
    return {
        "byKind": dict(sorted(by_kind.items())),
        "notInForce": [[r["line"], r["named"] if r["named"] == r["namedHigh"] or r["state"] != "inForce" else r["namedHigh"]] for r in numbered if r["state"] != "inForce"],
        "anchorMissing": [r["line"] for r in references if r["anchorKind"] == "missing"],
        "anchorElsewhere": [[r["line"], r["named"], r["anchorAt"]] for r in numbered
                            if r["state"] == "inForce" and r["anchorKind"] != "missing" and r["anchorAt"] != r["named"]],
        "partElsewhere": [[r["line"], r["partNamed"], r["partAt"]] for r in references
                          if r["partNamed"] and r["partAt"] and r["anchorKind"] == "body" and r["partNamed"] != r["partAt"]
                          and r["kind"] in ("part", "article") and (r["kind"] == "part" or r["anchorAt"] == r["named"])],
        "selfChecked": len(self_refs),
        "selfMissing": [[r["line"], r["part"], r["point"]] for r in self_refs if not r["exists"]],
        "duplicatePoints": [[r["line"], r["point"]] for r in duplicates],
    }


class ParseError(ValueError):
    pass


def parse_key(raw: str) -> tuple[int, ...]:
    parts = tuple(int(piece) for piece in re.split(r"\s*-\s*", raw) if piece)
    if not parts or len(parts) > 3 or any(part <= 0 for part in parts):
        raise ParseError(f"article key: {raw}")
    return parts


def code_of(key: tuple[int, ...]) -> int:
    a = key[0]
    b = key[1] if len(key) > 1 else 0
    c = key[2] if len(key) > 2 else 0
    if b >= 100 or c >= 100:
        raise ParseError(f"article key does not fit the code: {key}")
    return a * 10000 + b * 100 + c


def soften(line: str) -> str:
    text = (
        line.replace("’", "'")
        .replace("‘", "'")
        .replace("ʼ", "'")
        .replace("`", "'")
    )
    text = LINK_RE.sub(r"\1", text)
    text = re.sub(r"<[^>]+>", " ", text)
    text = text.replace("\\", "")
    text = text.lower()
    text = re.sub(r"[^0-9a-zа-яіїєґ'\s]", " ", text)
    return re.sub(r"\s+", " ", text).strip()


def git_head(path: Path) -> str:
    result = subprocess.run(
        ["git", "-C", str(path), "rev-parse", "HEAD"], check=True, capture_output=True, text=True
    )
    return result.stdout.strip()


def sha256(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def number_pins(lines: list[str]) -> list[dict]:
    """Pinned wordings: the softened line must match, and the words it captures must be the pinned ones."""
    found: list[dict] = []
    for line_no, name, wording, words, values in PINS:
        soft = soften(lines[line_no - 1])
        match = re.search(wording, soft)
        if not match:
            raise ParseError(f"line {line_no}: {name} is worded differently: {soft}")
        if list(match.groups()) != list(words):
            raise ParseError(f"line {line_no}: {name} captured {match.groups()}")
        found.append({"line": line_no, "name": name, "words": list(words), "values": list(values)})
    return found


def check_guards(lines: list[str]) -> list[dict]:
    """A wording that must stand on exactly the pinned lines of the text, notes aside."""
    found: list[dict] = []
    for name, wording, expected in GUARDS:
        hits = [n for n, line in enumerate(lines, 1) if not line.lstrip().startswith(">") and re.search(wording, soften(line))]
        if hits != list(expected):
            raise ParseError(f"guard {name}: lines {hits}")
        found.append({"name": name, "lines": hits})
    return found


def check_blocks(lines: list[str]) -> list[dict]:
    """The body lines between two lines of the text, notes and anchors aside, are exactly the pinned ones."""
    found: list[dict] = []
    for name, first, last, expected in globals().get("BLOCKS", []):
        hits = [
            n for n in range(first, last + 1)
            if lines[n - 1].strip() and not lines[n - 1].lstrip().startswith(">") and not ANCHOR_RE.match(lines[n - 1])
        ]
        if hits != list(expected):
            raise ParseError(f"block {name}: lines {hits}")
        found.append({"name": name, "lines": hits})
    return found


def tallies(data: dict) -> dict:
    return reference_tallies(data["references"], data["selfReferences"], data["duplicatePoints"])


def check_corpus(data: dict) -> None:
    if data["counts"] != EXPECTED_COUNTS:
        raise ParseError(f"counts changed: {data['counts']}")
    if data["tallies"] != EXPECTED_TALLIES:
        raise ParseError(f"tallies changed: {data['tallies']}")


def self_test() -> None:
    known = {(41,), (41, 1), (39,)}
    assert split_token("41-1", known) == ((41, 1), (41, 1))
    assert split_token("39-41", known) == ((39,), (41,))
    assert split_token("7-9", known) is None
    assert ordinal_of("третьою") == 3 and ordinal_of("дванадцятій") == 12 and ordinal_of("цієї") is None
    text = [
        "###### Стаття 1. Перша",
        '<a id="n1"></a>',
        "1\\. Частина перша.",
        '<a id="n2"></a>',
        "2\\. Частина друга, [частиною першою](#n2) цієї статті, [статті 3](#n9), пунктом 2 частини першої цієї статті.",
        '<a id="n9"></a>',
        "> {Статтю 3 виключено на підставі Закону}",
    ]
    walked = walk_references(text, True)
    first, second = walked["references"]
    assert (first["partNamed"], first["partAt"]) == (1, 2)
    assert (second["named"], second["state"], second["anchorStruck"]) == (30000, "excluded", 30000)
    assert [(r["kind"], r["exists"]) for r in walked["selfReferences"]] == [("part", True), ("part", True), ("point", False)]


STATE = {"inForce": "inForce", "excluded": "excluded", "absent": "absent", "none": "none"}


def lean_bool(value: bool) -> str:
    return "true" if value else "false"


def lean_list(values: list) -> str:
    return "[" + ", ".join(str(v) for v in values) + "]"


def lean_pairs(values: list) -> str:
    return "[" + ", ".join("(" + ", ".join(str(x) for x in v) + ")" for v in values) + "]"


def emit_lean(data: dict) -> str:
    t = data["tallies"]
    missing = [[line, part] for line, part, _ in t["selfMissing"]]
    lines = [
        f"import {LIB}.Basic",
        "",
        "set_option maxHeartbeats 0",
        "set_option maxRecDepth 100000",
        "",
        f"namespace {LIB}.Generated",
        "",
        f"open {LIB}",
        "",
        f"/- Corpus commit `{data['corpusCommit']}`. -/",
        "",
        "/-- Every link of the text to an anchor of the same text. `named`: the article the words of",
        "the link name (its code; 0 if they name none). `anchorAt`: the article the anchor stands",
        "in. `partNamed`, `partAt`: the part the words name and the part the anchor stands in. -/",
        "def references : List Ref := [",
        *[
            f"  {{ line := {r['line']}, source := {r['from']}, kind := .{r['kind']}, named := {r['named']}, "
            f"state := .{r['state']}, anchorAt := {r['anchorAt']}, anchorBody := {lean_bool(r['anchorKind'] == 'body')}, "
            f"partNamed := {r['partNamed']}, partAt := {r['partAt']}, counted := {lean_bool(not r['partsNumbered'])} }},"
            for r in data["references"]
        ],
        "]",
        "",
        "/-- Every «частиною … цієї статті», «пунктом … частини … цієї статті», «пунктом … цієї",
        "частини», and the same about another article («… статті N цього Кодексу», `other`), where",
        "the article spoken of numbers its parts: does the part, or the point, exist. -/",
        "def selfReferences : List SelfRef := [",
        *[
            f"  {{ line := {r['line']}, article := {r['article']}, part := {r['part']}, point := {lean_bool(r['kind'] in ('point', 'crossPoint'))}, other := {lean_bool(r['kind'].startswith('cross'))}, "
            f"found := {lean_bool(r['exists'])} }},"
            for r in data["selfReferences"]
        ],
        "]",
        "",
        "/-- Lines where a part has a second point with a number it already has. -/",
        f"def duplicatePoints : List Nat := {lean_list([line for line, _ in t['duplicatePoints']])}",
        "",
        *[
            x
            for pin in data["pins"]
            for x in (f"/-- Line {pin['line']}: {' / '.join(pin['words'])}. -/", f"def {pin['name']} : List Nat := {lean_list(pin['values'])}")
        ],
        *([""] if data["pins"] else []),
        f"theorem reference_count : references.length = {len(data['references'])} := rfl",
        f"theorem self_reference_count : selfReferences.length = {len(data['selfReferences'])} := rfl",
        "",
        "/-- Links whose words name an article that is not in force: the line and the article. -/",
        "theorem named_articles_not_in_force :",
        "    (references.filter (·.namesDead)).map (fun r => (r.line, r.named)) =",
        f"      {lean_pairs(t['notInForce'])} := by",
        "  decide",
        "",
        "/-- Links whose words name an article in force while the anchor stands in another article. -/",
        "theorem anchors_in_another_article :",
        "    (references.filter (·.anchorElsewhere)).map (fun r => (r.line, r.named, r.anchorAt)) =",
        f"      {lean_pairs(t['anchorElsewhere'])} := by",
        "  decide",
        "",
        "/-- Links whose words name one part while the anchor stands in another: the line, the part",
        "named, the part the anchor stands in. Only articles that number their parts. -/",
        "theorem parts_elsewhere :",
        "    ((references.filter (fun r => r.partElsewhere && !r.counted)).map (fun r => (r.line, r.partNamed, r.partAt))) =",
        f"      {lean_pairs([x for x, r in zip(t['partElsewhere'], data['partElsewhereCounted']) if not r])} := by",
        "  decide",
        "",
        "/-- The same for articles that do not number their parts, where a part is a count of paragraphs. -/",
        "theorem parts_elsewhere_by_count :",
        "    ((references.filter (fun r => r.partElsewhere && r.counted)).length) =",
        f"      {sum(1 for r in data['partElsewhereCounted'] if r)} := by",
        "  decide",
        "",
        "/-- Self-references to a part or a point the article does not have: the line and the part. -/",
        "theorem self_references_missing :",
        "    (selfReferences.filter (fun r => !r.found)).map (fun r => (r.line, r.part)) =",
        f"      {lean_pairs(missing)} := by",
        "  decide",
        "",
        *EXTRA_LEAN,
        f"end {LIB}.Generated",
        "",
    ]
    return "\n".join(lines)


def build(corpus: Path, skeleton: Path) -> dict:
    self_test()
    if git_head(corpus) != CORPUS_COMMIT:
        raise SystemExit("source-of-truth HEAD is not the pinned commit")
    if git_head(skeleton) != SKELETON_COMMIT:
        raise SystemExit("skeleton HEAD is not the pinned commit")
    act = corpus / "acts" / ACT_DIR
    meta = json.loads((act / "meta.json").read_text(encoding="utf-8"))
    if sha256(act / "source.htm") != SOURCE_SHA256 or meta["sha256"] != SOURCE_SHA256:
        raise SystemExit("source.htm hash does not match the pin")
    if meta["nreg"] != NREG or meta["edition_date"] != EDITION_DATE:
        raise SystemExit("meta.json does not match the pin")
    text_path = act / "text.md"
    lines = text_path.read_text(encoding="utf-8").splitlines()
    parsed = walk_references(lines, TITLE_ON_NEXT_LINE, BODY_NOTES)
    if len(parsed["headings"]) != EXPECTED_ARTICLES:
        raise ParseError(f"heading count {len(parsed['headings'])}")
    check_headings_against_skeleton(parsed["headings"], skeleton)
    for r in parsed["references"]:
        del r["text"]
    data = {
        "corpusCommit": CORPUS_COMMIT,
        "skeletonCommit": SKELETON_COMMIT,
        "nreg": NREG,
        "editionDate": EDITION_DATE,
        "sourceSha256": SOURCE_SHA256,
        "textSha256": sha256(text_path),
        "articleCount": len(parsed["headings"]),
        "struckNotes": parsed["struckNotes"],
        "references": parsed["references"],
        "selfReferences": parsed["selfReferences"],
        "duplicatePoints": parsed["duplicatePoints"],
        "pins": number_pins(lines),
        "guards": check_guards(lines),
        "blocks": check_blocks(lines),
    }
    data["counts"] = {
        "reference": len(data["references"]),
        "selfReference": len(data["selfReferences"]),
        "pin": len(data["pins"]),
    }
    data["tallies"] = tallies(data)
    by_line = defaultdict(list)
    for r in data["references"]:
        by_line[r["line"]].append(r)
    data["partElsewhereCounted"] = [
        next(not r["partsNumbered"] for r in by_line[line] if r["partNamed"] == named and r["partAt"] == at)
        for line, named, at in data["tallies"]["partElsewhere"]
    ]
    check_corpus(data)
    return data


def check_headings_against_skeleton(headings: list[dict], skeleton: Path) -> None:
    """The headings of the text are the articles of the skeleton, in order, with the same codes."""
    saved = json.loads((skeleton / "data" / "skeleton.json").read_text(encoding="utf-8"))
    act = next(item for item in saved["acts"] if item["slug"] == SKELETON_SLUG)
    if act["lean"] != SKELETON_LEAN or [a["code"] for a in act["articles"]] != [h["code"] for h in headings]:
        raise ParseError("the headings are not the articles of the skeleton")


def write_outputs(data: dict) -> None:
    data_path = ROOT / "data" / "references.json"
    lean_path = ROOT / LIB / "Generated.lean"
    data_path.parent.mkdir(parents=True, exist_ok=True)
    data_path.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    lean_path.write_text(emit_lean(data), encoding="utf-8")


def main() -> None:
    corpus = Path(sys.argv[1]) if len(sys.argv) > 1 else DEFAULT_CORPUS
    skeleton = Path(sys.argv[2]) if len(sys.argv) > 2 else DEFAULT_SKELETON
    data = build(corpus, skeleton)
    write_outputs(data)
    print(data["counts"])
    print(data["tallies"])


if __name__ == "__main__":
    main()
