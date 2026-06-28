# Student Social Media Addiction - SQL Case Study

An exploratory data analysis (EDA) project using **MySQL** to uncover patterns
in how social media usage affects students' academic performance, sleep, mental
health, and relationships.

---

## Dataset

**Source:** [Kaggle - Student Social Media and Relationships](https://www.kaggle.com/datasets/thedrzee/student-social-media-and-relationships)

- **705 students** across 110 countries
- **13 features** per student

| Column | Type | Description |
|---|---|---|
| Student_ID | Integer | Unique respondent identifier |
| Age | Integer | Age in years |
| Gender | Categorical | Male / Female |
| Academic_Level | Categorical | High School / Undergraduate / Graduate |
| Country | Categorical | Country of residence |
| Avg_Daily_Usage_Hours | Float | Avg hours/day on social media |
| Most_Used_Platform | Categorical | Primary platform (Instagram, TikTok, etc.) |
| Affects_Academic_Performance | Boolean | Self-reported academic impact (Yes/No) |
| Sleep_Hours_Per_Night | Float | Avg sleep hours per night |
| Mental_Health_Score | Integer | Self-rated mental health (1-10) |
| Relationship_Status | Categorical | Single / In Relationship / Complicated |
| Conflicts_Over_Social_Media | Integer | Relationship conflicts caused by social media |
| Addicted_Score | Integer | Addiction score (1-10) |

---

## EDA Approach

Before diving into analysis, the following checks were performed:

- Verified row-level grain (each row = one unique student)
- Confirmed 0 duplicate Student IDs and 0 NULL values across all 13 columns
- Checked min/max ranges on all numeric columns for anomalies
- Explored distinct values for all categorical columns

---

## Key Questions Explored

**Q1 - Does social media negatively impact academics?**
Students who reported academic impact had a higher avg addiction score
and used social media about 2 more hours per day than those who said it didn't.

**Q2 - Does more usage lead to less sleep?**
Yes - there is a clear inverse relationship between daily usage hours and
sleep. A similar inverse relationship was found between addiction score and
sleep hours.

**Q3 - Does addiction lead to more relationship conflicts?**
Yes - students with higher addiction scores consistently had more
social media-related relationship conflicts.

**Q4 - Which platform has the highest addiction score?**
WhatsApp ranked highest by avg addiction score, but with only 54 users
in the dataset its average may be skewed by the small sample size.

**Q5 - Which platforms are popular at each academic level?**
- High School: Instagram -> TikTok -> Snapchat
- Undergraduate: Instagram -> TikTok -> Facebook
- Graduate: Facebook -> Instagram -> TikTok

Notably, LinkedIn did not crack the top 3 for graduate students.

**Q6 - Which academic level has the most addicted students?**
Undergraduates had the highest count of students with an addiction score >= 8,
though they also had the largest sample size (353 vs 325 grad, 27 high school),
so raw counts should be interpreted with caution.

---

## Files

| File | Description |
|---|---|
| `Aman_Sardana_case_study1.sql` | Full EDA query file with inline commentary |

---

## Tech Stack

- MySQL

---

## Author

Aman Sardana