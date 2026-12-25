-- Project: Women's Health Awareness Survey
-- Analysis: GTN and Ovarian Cancer Awareness
-- Database: SQLite
-- Source table: survey_responses
-- Note: Queries are organised into sections. Original query logic is retained.
-- Review flags are documented at the end; see before using this file as a final portfolio artifact.

-- ============================================================
-- 1. INITIAL DATA EXPLORATION
-- ============================================================

select count(*) as total_responses from survey_responses;

select * from survey_responses limit 5;

select "Section 1 : Demographic " as age_group, count(*) as total
from survey_responses
group by "Section 1 : Demographics"
order by total desc;

select count(*) as total_responses from survey_responses;

select
    count(*) as total_rows,
    count("Timestamp") as timestamp_filled,
    count("What is your highest education level?") as education_filled,
    count("What is your current status?") as status_filled
from survey_responses;

PRAGMA table_info(survey_responses);


-- ============================================================
-- 2. GTN AWARENESS
-- ============================================================

select
    "Do you know that GTN is a pregnancy-related condition?" as awareness,
    count(*) as responses
from survey_responses
group by awareness
order by responses desc;

select
    "Do you know that GTN is highly curable if detected early?" as awareness,
    count(*) as responses
from survey_responses
group by awareness
order by responses desc;

SELECT
    "What is your highest education level?" AS education,
    "Do you know that GTN is a pregnancy-related condition?" AS awareness,
    COUNT(*) AS responses
FROM survey_responses
GROUP BY education, awareness
ORDER BY education, responses DESC;

SELECT
    "What is your current status?" AS current_status,
    "Do you know that GTN is a pregnancy-related condition?" AS awareness,
    COUNT(*) AS responses
FROM survey_responses
GROUP BY current_status, awareness
ORDER BY current_status, responses DESC;

SELECT
    "What is your current status?" AS current_status,
    "Do you know that GTN is highly curable if detected early?" AS awareness,
    COUNT(*) AS responses
FROM survey_responses
GROUP BY current_status, awareness
ORDER BY current_status, responses DESC;

SELECT
    "Have you ever been pregnant?" AS pregnancy_history,
    "Do you know that GTN is a pregnancy-related condition?" AS gtn_awareness,
    COUNT(*) AS respondents
FROM survey_responses
GROUP BY pregnancy_history, gtn_awareness
ORDER BY pregnancy_history, gtn_awareness;

SELECT
    "Do you know that GTN is a pregnancy-related condition?" AS gtn_awareness,
    "Do you know that GTN is highly curable if detected early?" AS gtn_curability_awareness,
    COUNT(*) AS respondents
FROM survey_responses
GROUP BY gtn_awareness, gtn_curability_awareness
ORDER BY gtn_awareness, gtn_curability_awareness;

SELECT
    "If you had unusual bleeding after pregnancy, would you seek immediate medical help?" AS response,
    COUNT(*) AS respondents
FROM survey_responses
GROUP BY response
ORDER BY respondents DESC;

SELECT
    "Do you know that GTN is a pregnancy-related condition?" AS gtn_awareness,
    "If you had unusual bleeding after pregnancy, would you seek immediate medical help?" AS help_seeking,
    COUNT(*) AS respondents
FROM survey_responses
GROUP BY gtn_awareness, help_seeking
ORDER BY gtn_awareness, help_seeking;

SELECT
    "Do you know that GTN is a pregnancy-related condition?" AS gtn_awareness,
    "Do you feel you have enough knowledge to manage your own reproductive health?" AS knowledge_level,
    COUNT(*) AS respondents
FROM survey_responses
GROUP BY gtn_awareness, knowledge_level
ORDER BY gtn_awareness, knowledge_level;


-- ============================================================
-- 3. OVARIAN CANCER SYMPTOM AWARENESS
-- ============================================================

SELECT
    "Can you identify any symptom of ovarian cancer? (select all that apply)" AS selected_symptoms,
    COUNT(*) AS responses
FROM survey_responses
GROUP BY selected_symptoms
ORDER BY responses DESC;

SELECT
    'Pelvic pain' AS symptom,
    SUM(CASE WHEN instr("Can you identify any symptom of ovarian cancer? (select all that apply)", 'Pelvic pain') > 0 THEN 1 ELSE 0 END) AS respondents
FROM survey_responses
UNION ALL
SELECT
    'Bloating',
    SUM(CASE WHEN instr("Can you identify any symptom of ovarian cancer? (select all that apply)", 'Bloating') > 0 THEN 1 ELSE 0 END)
FROM survey_responses
UNION ALL
SELECT
    'Fatigue',
    SUM(CASE WHEN instr("Can you identify any symptom of ovarian cancer? (select all that apply)", 'Fatigue') > 0 THEN 1 ELSE 0 END)
FROM survey_responses
UNION ALL
SELECT
    'Frequent urination',
    SUM(CASE WHEN instr("Can you identify any symptom of ovarian cancer? (select all that apply)", 'Frequent urination') > 0 THEN 1 ELSE 0 END)
FROM survey_responses;

SELECT
    "What is your highest education level?" AS education,
    "Have you heard about ovarian cancer?" AS awareness,
    COUNT(*) AS responses
FROM survey_responses
GROUP BY education, awareness
ORDER BY education, responses DESC;

SELECT
    CASE
        WHEN instr("Can you identify any symptom of ovarian cancer? (select all that apply)", 'I don’t know any symptoms') > 0
        THEN 'No symptoms identified'
        ELSE 'At least one symptom identified'
    END AS symptom_awareness,
    "Have you ever had a gynecological check-up in the past year?" AS checkup,
    COUNT(*) AS respondents
FROM survey_responses
GROUP BY symptom_awareness, checkup
ORDER BY symptom_awareness, checkup;

SELECT
    CASE
        WHEN TRIM("Can you identify any symptom of ovarian cancer? (select all that apply)") = 'I don’t know any symptoms'
        THEN 'Unable to identify symptoms'
        ELSE 'Identified at least one symptom'
    END AS recognition_group,
    COUNT(*) AS respondents,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM survey_responses), 2) AS percentage
FROM survey_responses
GROUP BY recognition_group
ORDER BY respondents DESC;

SELECT
    'Pelvic pain' AS symptom,
    COUNT(*) AS respondents,
    ROUND(COUNT(*) * 100.0 / 34, 2) AS percentage
FROM survey_responses
WHERE instr("Can you identify any symptom of ovarian cancer? (select all that apply)", 'Pelvic pain') > 0
UNION ALL
SELECT 'Bloating', COUNT(*), ROUND(COUNT(*) * 100.0 / 34, 2)
FROM survey_responses
WHERE instr("Can you identify any symptom of ovarian cancer? (select all that apply)", 'Bloating') > 0
UNION ALL
SELECT 'Fatigue', COUNT(*), ROUND(COUNT(*) * 100.0 / 34, 2)
FROM survey_responses
WHERE instr("Can you identify any symptom of ovarian cancer? (select all that apply)", 'Fatigue') > 0
UNION ALL
SELECT 'Frequent urination', COUNT(*), ROUND(COUNT(*) * 100.0 / 34, 2)
FROM survey_responses
WHERE instr("Can you identify any symptom of ovarian cancer? (select all that apply)", 'Frequent urination') > 0;


-- ============================================================
-- 4. GYNAECOLOGICAL CHECK-UPS AND HEALTHCARE BARRIERS
-- ============================================================

SELECT
    "What is your highest education level?" AS education,
    "Have you ever had a gynecological check-up in the past year?" AS checkup,
    COUNT(*) AS responses
FROM survey_responses
GROUP BY education, checkup
ORDER BY education, responses DESC;

SELECT
    "What stops you from seeking gynecological care? (select all that apply)" AS barrier,
    COUNT(*) AS responses
FROM survey_responses
GROUP BY barrier
ORDER BY responses DESC;

SELECT
    'No Symptoms' AS barrier,
    SUM(CASE WHEN instr("What stops you from seeking gynecological care? (select all that apply)", 'No Symptoms') > 0 THEN 1 ELSE 0 END) AS respondents
FROM survey_responses
UNION ALL
SELECT 'Lack of Awareness',
    SUM(CASE WHEN instr("What stops you from seeking gynecological care? (select all that apply)", 'Lack of Awareness') > 0 THEN 1 ELSE 0 END)
FROM survey_responses
UNION ALL
SELECT 'Fees',
    SUM(CASE WHEN instr("What stops you from seeking gynecological care? (select all that apply)", 'Fees') > 0 THEN 1 ELSE 0 END)
FROM survey_responses
UNION ALL
SELECT 'Fear',
    SUM(CASE WHEN instr("What stops you from seeking gynecological care? (select all that apply)", 'Fear') > 0 THEN 1 ELSE 0 END)
FROM survey_responses
UNION ALL
SELECT 'Embarrassment',
    SUM(CASE WHEN instr("What stops you from seeking gynecological care? (select all that apply)", 'Embarrassment') > 0 THEN 1 ELSE 0 END)
FROM survey_responses
UNION ALL
SELECT 'No barrier',
    SUM(CASE WHEN instr("What stops you from seeking gynecological care? (select all that apply)", 'No barrier') > 0 THEN 1 ELSE 0 END)
FROM survey_responses;

SELECT
    "Have you ever had a gynecological check-up in the past year?" AS checkup_status,
    COUNT(*) AS respondents,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM survey_responses), 2) AS percentage
FROM survey_responses
GROUP BY checkup_status
ORDER BY respondents DESC;

SELECT
    'No Symptoms' AS barrier,
    COUNT(*) AS respondents,
    ROUND(COUNT(*) * 100.0 / 34, 2) AS percentage
FROM survey_responses
WHERE instr("What stops you from seeking gynecological care? (select all that apply)", 'No Symptoms') > 0
UNION ALL
SELECT 'Lack of Awareness', COUNT(*), ROUND(COUNT(*) * 100.0 / 34, 2)
FROM survey_responses
WHERE instr("What stops you from seeking gynecological care? (select all that apply)", 'Lack of Awareness') > 0
UNION ALL
SELECT 'Fees', COUNT(*), ROUND(COUNT(*) * 100.0 / 34, 2)
FROM survey_responses
WHERE instr("What stops you from seeking gynecological care? (select all that apply)", 'Fees') > 0
UNION ALL
SELECT 'Fear', COUNT(*), ROUND(COUNT(*) * 100.0 / 34, 2)
FROM survey_responses
WHERE instr("What stops you from seeking gynecological care? (select all that apply)", 'Fear') > 0
UNION ALL
SELECT 'Embarrassment', COUNT(*), ROUND(COUNT(*) * 100.0 / 34, 2)
FROM survey_responses
WHERE instr("What stops you from seeking gynecological care? (select all that apply)", 'Embarrassment') > 0
UNION ALL
SELECT 'No barrier', COUNT(*), ROUND(COUNT(*) * 100.0 / 34, 2)
FROM survey_responses
WHERE instr("What stops you from seeking gynecological care? (select all that apply)", 'No barrier') > 0;

SELECT
    CASE
        WHEN instr("Can you identify any symptom of ovarian cancer? (select all that apply)", 'I don’t know any symptoms') > 0
        THEN 'Unable to identify symptoms'
        ELSE 'Identified at least one symptom'
    END AS symptom_recognition,
    "Have you ever had a gynecological check-up in the past year?" AS checkup_status,
    COUNT(*) AS respondents
FROM survey_responses
GROUP BY symptom_recognition, checkup_status
ORDER BY symptom_recognition, checkup_status;


-- ============================================================
-- 5. WOMEN'S HEALTH INFORMATION SOURCES
-- ============================================================

SELECT
    "Where do you get your women's health information? (select all that apply)" AS information_source,
    COUNT(*) AS responses
FROM survey_responses
GROUP BY information_source
ORDER BY responses DESC;

SELECT
    'Doctor' AS information_source,
    SUM(CASE WHEN instr("Where do you get your women's health information? (select all that apply)", 'Doctor') > 0 THEN 1 ELSE 0 END) AS respondents
FROM survey_responses
UNION ALL
SELECT 'Internet',
    SUM(CASE WHEN instr("Where do you get your women's health information? (select all that apply)", 'Internet') > 0 THEN 1 ELSE 0 END)
FROM survey_responses
UNION ALL
SELECT 'Family Friends',
    SUM(CASE WHEN instr("Where do you get your women's health information? (select all that apply)", 'Family Friends') > 0 THEN 1 ELSE 0 END)
FROM survey_responses
UNION ALL
SELECT 'Social Media',
    SUM(CASE WHEN instr("Where do you get your women's health information? (select all that apply)", 'Social Media') > 0 THEN 1 ELSE 0 END)
FROM survey_responses;

SELECT
    'Doctor' AS information_source,
    COUNT(*) AS respondents,
    ROUND(COUNT(*) * 100.0 / 34, 2) AS percentage
FROM survey_responses
WHERE instr("Where do you get your women's health information? (select all that apply)", 'Doctor') > 0
UNION ALL
SELECT 'Internet', COUNT(*), ROUND(COUNT(*) * 100.0 / 34, 2)
FROM survey_responses
WHERE instr("Where do you get your women's health information? (select all that apply)", 'Internet') > 0
UNION ALL
SELECT 'Family Friends', COUNT(*), ROUND(COUNT(*) * 100.0 / 34, 2)
FROM survey_responses
WHERE instr("Where do you get your women's health information? (select all that apply)", 'Family Friends') > 0
UNION ALL
SELECT 'Social Media', COUNT(*), ROUND(COUNT(*) * 100.0 / 34, 2)
FROM survey_responses
WHERE instr("Where do you get your women's health information? (select all that apply)", 'Social Media') > 0;

SELECT
    'Doctor' AS information_source,
    COUNT(*) AS respondents,
    ROUND(COUNT(*) * 100.0 / 33, 2) AS percentage
FROM survey_responses
WHERE instr("Where do you get your women's health information? (select all that apply)", 'Doctor') > 0
UNION ALL
SELECT 'Internet', COUNT(*), ROUND(COUNT(*) * 100.0 / 33, 2)
FROM survey_responses
WHERE instr("Where do you get your women's health information? (select all that apply)", 'Internet') > 0
UNION ALL
SELECT 'Family Friends', COUNT(*), ROUND(COUNT(*) * 100.0 / 33, 2)
FROM survey_responses
WHERE instr("Where do you get your women's health information? (select all that apply)", 'Family Friends') > 0
UNION ALL
SELECT 'Social Media', COUNT(*), ROUND(COUNT(*) * 100.0 / 33, 2)
FROM survey_responses
WHERE instr("Where do you get your women's health information? (select all that apply)", 'Social Media') > 0;


-- ============================================================
-- 6. REPRODUCTIVE-HEALTH KNOWLEDGE
-- ============================================================

SELECT
    "Do you feel you have enough knowledge to manage your own reproductive health?" AS knowledge_level,
    COUNT(*) AS responses
FROM survey_responses
GROUP BY knowledge_level
ORDER BY responses DESC;

SELECT
    "Do you feel you have enough knowledge to manage your own reproductive health?" AS knowledge_level,
    "Have you ever had a gynecological check-up in the past year?" AS checkup,
    COUNT(*) AS respondents
FROM survey_responses
GROUP BY knowledge_level, checkup
ORDER BY knowledge_level, checkup;

SELECT
    "What is your highest education level?" AS education,
    "Do you feel you have enough knowledge to manage your own reproductive health?" AS knowledge_level,
    COUNT(*) AS respondents
FROM survey_responses
GROUP BY education, knowledge_level
ORDER BY education, knowledge_level;

SELECT
    "Have you ever been pregnant?" AS pregnancy_history,
    "Do you feel you have enough knowledge to manage your own reproductive health?" AS knowledge_level,
    COUNT(*) AS respondents
FROM survey_responses
GROUP BY pregnancy_history, knowledge_level
ORDER BY pregnancy_history, knowledge_level;

SELECT
    "Do you feel you have enough knowledge to manage your own reproductive health?" AS knowledge_level,
    COUNT(*) AS respondents,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM survey_responses), 2) AS percentage
FROM survey_responses
GROUP BY knowledge_level
ORDER BY respondents DESC;

SELECT
    "Do you feel you have enough knowledge to manage your own reproductive health?" AS knowledge_level,
    COUNT(*) AS respondents,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS valid_percentage
FROM survey_responses
WHERE TRIM(COALESCE("Do you feel you have enough knowledge to manage your own reproductive health?", '')) <> ''
GROUP BY knowledge_level
ORDER BY respondents DESC;


-- ============================================================
-- 7. COMBINED / COMPARATIVE ANALYSIS
-- ============================================================

SELECT
    "What is your highest education level?" AS education,
    "Do you know that GTN is a pregnancy-related condition?" AS awareness,
    COUNT(*) AS responses
FROM survey_responses
GROUP BY education, awareness
ORDER BY education, responses DESC;

SELECT
    "What is your current status?" AS current_status,
    "Do you know that GTN is a pregnancy-related condition?" AS awareness,
    COUNT(*) AS responses
FROM survey_responses
GROUP BY current_status, awareness
ORDER BY current_status, responses DESC;

SELECT
    "What is your current status?" AS current_status,
    "Do you know that GTN is highly curable if detected early?" AS awareness,
    COUNT(*) AS responses
FROM survey_responses
GROUP BY current_status, awareness
ORDER BY current_status, responses DESC;

SELECT
    "Do you know that GTN is a pregnancy-related condition?" AS gtn_awareness,
    "Do you feel you have enough knowledge to manage your own reproductive health?" AS health_knowledge,
    COUNT(*) AS respondents
FROM survey_responses
GROUP BY gtn_awareness, health_knowledge
ORDER BY gtn_awareness, health_knowledge;

SELECT
    "Do you know that GTN is a pregnancy-related condition?" AS gtn_awareness,
    "If you had unusual bleeding after pregnancy, would you seek immediate medical help?" AS help_seeking,
    COUNT(*) AS respondents
FROM survey_responses
GROUP BY gtn_awareness, help_seeking
ORDER BY gtn_awareness, help_seeking;

SELECT
    "What is your highest education level?" AS education,
    "Do you feel you have enough knowledge to manage your own reproductive health?" AS health_knowledge,
    COUNT(*) AS respondents
FROM survey_responses
GROUP BY education, health_knowledge
ORDER BY education, health_knowledge;

SELECT
    "Have you ever been pregnant?" AS pregnancy_history,
    "Do you know that GTN is a pregnancy-related condition?" AS gtn_awareness,
    COUNT(*) AS respondents
FROM survey_responses
GROUP BY pregnancy_history, gtn_awareness
ORDER BY pregnancy_history, gtn_awareness;

SELECT
    "Have you ever been pregnant?" AS pregnancy_history,
    "Have you ever had a gynecological check-up in the past year?" AS checkup_status,
    COUNT(*) AS respondents
FROM survey_responses
GROUP BY pregnancy_history, checkup_status
ORDER BY pregnancy_history, checkup_status;

SELECT
    'GTN pregnancy-related awareness' AS analysis,
    "Do you know that GTN is a pregnancy-related condition?" AS category,
    COUNT(*) AS respondents,
    ROUND(COUNT(*) * 100.0 / 34, 2) AS percentage
FROM survey_responses
GROUP BY "Do you know that GTN is a pregnancy-related condition?"
UNION ALL
SELECT
    'GTN early curability awareness',
    "Do you know that GTN is highly curable if detected early?",
    COUNT(*),
    ROUND(COUNT(*) * 100.0 / 34, 2)
FROM survey_responses
GROUP BY "Do you know that GTN is highly curable if detected early?"
UNION ALL
SELECT
    'Help-seeking intention',
    "If you had unusual bleeding after pregnancy, would you seek immediate medical help?",
    COUNT(*),
    ROUND(COUNT(*) * 100.0 / 34, 2)
FROM survey_responses
GROUP BY "If you had unusual bleeding after pregnancy, would you seek immediate medical help?"
ORDER BY analysis, respondents DESC;

SELECT
    'Ovarian symptom recognition' AS analysis,
    CASE
        WHEN instr("Can you identify any symptom of ovarian cancer? (select all that apply)", 'I don’t know any symptoms') > 0
        THEN 'Unable to identify symptoms'
        ELSE 'Identified at least one symptom'
    END AS category,
    COUNT(*) AS respondents,
    ROUND(COUNT(*) * 100.0 / 34, 2) AS percentage
FROM survey_responses
GROUP BY category
UNION ALL
SELECT
    'Gynaecological check-up',
    "Have you ever had a gynecological check-up in the past year?",
    COUNT(*),
    ROUND(COUNT(*) * 100.0 / 34, 2)
FROM survey_responses
GROUP BY "Have you ever had a gynecological check-up in the past year?"
UNION ALL
SELECT
    'Reproductive-health knowledge',
    "Do you feel you have enough knowledge to manage your own reproductive health?",
    COUNT(*),
    ROUND(COUNT(*) * 100.0 / 34, 2)
FROM survey_responses
GROUP BY "Do you feel you have enough knowledge to manage your own reproductive health?";


-- ============================================================
-- 8. DATA QUALITY: MISSING VALUES AND DUPLICATES
-- ============================================================

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT "Timestamp") AS unique_timestamps,
    COUNT(*) - COUNT(DISTINCT "Timestamp") AS possible_duplicate_rows
FROM survey_responses;

-- Initial missing-value check (does not count NULL values correctly).
SELECT
    COUNT(*) AS total_responses,
    SUM(CASE WHEN TRIM("What is your highest education level?") = '' THEN 1 ELSE 0 END) AS missing_education,
    SUM(CASE WHEN TRIM("What is your current status?") = '' THEN 1 ELSE 0 END) AS missing_status,
    SUM(CASE WHEN TRIM("Do you know that GTN is a pregnancy-related condition?") = '' THEN 1 ELSE 0 END) AS missing_gtn_awareness,
    SUM(CASE WHEN TRIM("Can you identify any symptom of ovarian cancer? (select all that apply)") = '' THEN 1 ELSE 0 END) AS missing_symptom_response,
    SUM(CASE WHEN TRIM("Do you feel you have enough knowledge to manage your own reproductive health?") = '' THEN 1 ELSE 0 END) AS missing_knowledge
FROM survey_responses;

SELECT
    DISTINCT "What is your highest education level?" AS education
FROM survey_responses
ORDER BY education;

SELECT DISTINCT
    "Have you ever been pregnant?" AS pregnancy_history
FROM survey_responses
ORDER BY pregnancy_history;

-- Corrected missing-value check using COALESCE to handle NULL and blank values.
SELECT
    COUNT(*) AS total_responses,
    SUM(CASE WHEN TRIM(COALESCE("Timestamp", '')) = '' THEN 1 ELSE 0 END) AS missing_timestamp,
    SUM(CASE WHEN TRIM(COALESCE("What is your highest education level?", '')) = '' THEN 1 ELSE 0 END) AS missing_education,
    SUM(CASE WHEN TRIM(COALESCE("What is your current status?", '')) = '' THEN 1 ELSE 0 END) AS missing_status,
    SUM(CASE WHEN TRIM(COALESCE("Have you ever been pregnant?", '')) = '' THEN 1 ELSE 0 END) AS missing_pregnancy_history,
    SUM(CASE WHEN TRIM(COALESCE("Do you know that GTN is a pregnancy-related condition?", '')) = '' THEN 1 ELSE 0 END) AS missing_gtn_awareness,
    SUM(CASE WHEN TRIM(COALESCE("Do you know that GTN is highly curable if detected early?", '')) = '' THEN 1 ELSE 0 END) AS missing_gtn_curability,
    SUM(CASE WHEN TRIM(COALESCE("Can you identify any symptom of ovarian cancer? (select all that apply)", '')) = '' THEN 1 ELSE 0 END) AS missing_ovarian_symptoms,
    SUM(CASE WHEN TRIM(COALESCE("Have you ever had a gynecological check-up in the past year?", '')) = '' THEN 1 ELSE 0 END) AS missing_checkup,
    SUM(CASE WHEN TRIM(COALESCE("What stops you from seeking gynecological care? (select all that apply)", '')) = '' THEN 1 ELSE 0 END) AS missing_barriers,
    SUM(CASE WHEN TRIM(COALESCE("Where do you get your women's health information? (select all that apply)", '')) = '' THEN 1 ELSE 0 END) AS missing_information_source,
    SUM(CASE WHEN TRIM(COALESCE("Do you feel you have enough knowledge to manage your own reproductive health?", '')) = '' THEN 1 ELSE 0 END) AS missing_health_knowledge
FROM survey_responses;

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT
        "What is your highest education level?" ||
        "What is your current status?" ||
        "Have you ever been pregnant?" ||
        "Do you know that GTN is a pregnancy-related condition?" ||
        "Do you know that GTN is highly curable if detected early?" ||
        "Can you identify any symptom of ovarian cancer? (select all that apply)" ||
        "Have you ever had a gynecological check-up in the past year?" ||
        "What stops you from seeking gynecological care? (select all that apply)" ||
        "Where do you get your women's health information? (select all that apply)" ||
        "Do you feel you have enough knowledge to manage your own reproductive health?"
    ) AS distinct_response_patterns
FROM survey_responses;

SELECT
    "What is your highest education level?" AS education,
    "What is your current status?" AS current_status,
    "Have you ever been pregnant?" AS pregnancy_history,
    COUNT(*) AS frequency
FROM survey_responses
GROUP BY
    "What is your highest education level?",
    "What is your current status?",
    "Have you ever been pregnant?"
HAVING COUNT(*) > 1
ORDER BY frequency DESC;

SELECT
    "Timestamp",
    COUNT(*) AS frequency
FROM survey_responses
GROUP BY "Timestamp"
HAVING COUNT(*) > 1;

SELECT
    SUM(CASE WHEN TRIM(COALESCE("Where do you get your women's health information? (select all that apply)", '')) = '' THEN 1 ELSE 0 END) AS missing_information_source,
    SUM(CASE WHEN TRIM(COALESCE("Do you feel you have enough knowledge to manage your own reproductive health?", '')) = '' THEN 1 ELSE 0 END) AS missing_health_knowledge
FROM survey_responses;

SELECT
    "Timestamp",
    "Where do you get your women's health information? (select all that apply)" AS information_source,
    "Do you feel you have enough knowledge to manage your own reproductive health?" AS health_knowledge
FROM survey_responses
WHERE
    TRIM(COALESCE("Where do you get your women's health information? (select all that apply)", '')) = ''
    OR
    TRIM(COALESCE("Do you feel you have enough knowledge to manage your own reproductive health?", '')) = '';

SELECT
    COUNT(*) AS total_records,
    SUM(CASE WHEN TRIM(COALESCE("Where do you get your women's health information? (select all that apply)", '')) = '' THEN 1 ELSE 0 END) AS missing_information_source,
    SUM(CASE WHEN TRIM(COALESCE("Do you feel you have enough knowledge to manage your own reproductive health?", '')) = '' THEN 1 ELSE 0 END) AS missing_health_knowledge,
    COUNT(*) -
    SUM(CASE WHEN TRIM(COALESCE("Do you feel you have enough knowledge to manage your own reproductive health?", '')) = '' THEN 1 ELSE 0 END) AS valid_health_knowledge_responses
FROM survey_responses;

SELECT
    COUNT(*) AS total_records,
    COUNT(NULLIF(TRIM("What is your highest education level?"), '')) AS education_valid,
    COUNT(NULLIF(TRIM("What is your current status?"), '')) AS status_valid,
    COUNT(NULLIF(TRIM("Have you ever been pregnant?"), '')) AS pregnancy_valid,
    COUNT(NULLIF(TRIM("Do you know that GTN is a pregnancy-related condition?"), '')) AS gtn_awareness_valid,
    COUNT(NULLIF(TRIM("Do you know that GTN is highly curable if detected early?"), '')) AS curability_valid,
    COUNT(NULLIF(TRIM("If you had unusual bleeding after pregnancy, would you seek immediate medical help?"), '')) AS help_seeking_valid,
    COUNT(NULLIF(TRIM("Can you identify any symptom of ovarian cancer? (select all that apply)"), '')) AS ovarian_symptoms_valid,
    COUNT(NULLIF(TRIM("Have you ever had a gynecological check-up in the past year?"), '')) AS checkup_valid,
    COUNT(NULLIF(TRIM("What stops you from seeking gynecological care? (select all that apply)"), '')) AS barriers_valid,
    COUNT(NULLIF(TRIM("Where do you get your women's health information? (select all that apply)"), '')) AS information_source_valid,
    COUNT(NULLIF(TRIM("Do you feel you have enough knowledge to manage your own reproductive health?"), '')) AS health_knowledge_valid
FROM survey_responses;


-- ============================================================
-- 9. REVIEW NOTES BEFORE FINAL PORTFOLIO PUBLICATION
-- ============================================================
-- 1. One query above refers to "Have you heard about ovarian cancer?",
--    which is not a confirmed column in the final 16-column schema.
--    Verify the schema or remove/update this query before presenting it as final.
--
-- 2. Some earlier multi-select percentage queries use denominator 34.
--    The later information-source query uses 33 valid responses. Confirm the
--    correct denominator for each variable; information source and health
--    knowledge have 33 valid responses according to the project data checks.
--
-- 3. The initial missing-value query using TRIM(column) = '' does not count
--    NULL values. The corrected COALESCE version is included below it.
--
-- 4. The recognition-group query using exact equality may classify blanks
--    differently from the query using instr(). Review if blank values exist.
--
-- 5. The "distinct response patterns" concatenation should ideally use
--    separators and COALESCE to avoid accidental collisions or NULL effects.
--
-- 6. This file preserves exploratory and repeated queries from the supplied
--    history; it is not yet a fully deduplicated final analysis script.
