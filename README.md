# HR Attrition Analysis

I wanted to practise the kind of question an HR team actually asks: why are people leaving, and where should we act first? I used IBM's HR attrition dataset (1,470 employees) and worked through it in Excel and SQL.

Short case study: [Why do employees leave?](https://suhitha.notion.site/Why-do-employees-leave-An-HR-attrition-case-study-520a4780c7818312852401eb9c5f8711)

![Dashboard](images/dashboard.png)

## Data

IBM HR Analytics Employee Attrition & Performance, from Kaggle:
https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset

It's a fictional dataset made by IBM data scientists. 1,470 rows, 35 columns. The `Attrition` column says whether the employee left (Yes/No).

## Cleaning

The data was already quite clean. No blanks, no duplicate rows, and every EmployeeNumber is unique.

I dropped 3 columns because they have the same value for everyone (EmployeeCount = 1, Over18 = Y, StandardHours = 80), so they can't explain anything.

Then I added 4 helper columns in Excel:
- AttritionFlag: 1 if the person left, 0 if not, so I can add it up
- IncomeBand: under 3k / 3k-6k / 6k-10k / 10k+ (monthly income)
- TenureBand: 0-2 / 3-5 / 6-10 / 10+ years at the company
- JobSatisfactionLabel: the data uses 1 to 4, so I mapped it to Low, Medium, High, Very High

## What I looked at

Overall 237 out of 1,470 people left, so attrition is 16.1%.

| Question | What I found |
|---|---|
| Which department loses the most people? | Sales 20.6%, HR 19.0%, R&D 13.8% |
| Does overtime matter? | Yes, a lot. 30.5% with overtime vs 10.4% without |
| Do lower paid people leave more? | 28.6% in the under-3k band vs 8.9% in the 10k+ band |
| When do people leave? | Mostly early. 29.8% in the first 2 years vs 8.1% after 10+ years |
| Does job satisfaction matter? | 22.8% at Low vs 11.3% at Very High |

Two things I noticed while digging:
- Sales Representatives have the highest attrition of any role, 39.8% (33 of 83 people). Lab Technicians are next at 23.9%.
- When I combined overtime with tenure, 51.0% of people in their first 2 years who were doing overtime had left. That was the most surprising number for me.

## My recommendations

1. Look at overtime first, especially for new joiners. Track it by team every month.
2. Put more effort into the first two years: proper onboarding, a buddy, and check-ins at 3, 6 and 12 months.
3. Review pay and workload for Sales Representatives and Lab Technicians. Both roles have a median monthly income under 3k, while the overall median is around 4.9k.

## Things to keep in mind

- The data is fictional, so this shows the method more than real facts about a company.
- These are patterns, not proof of cause. Overtime and low pay overlap, and I haven't separated their effects yet.
- The income bands are my own choice, and the dataset doesn't say which currency it uses.

## Files

- `excel/HR_Attrition_Dashboard.xlsx`: Dashboard, Analysis, Data and Cleaning notes sheets
- `sql/attrition_analysis.sql`: the queries I used for each question
- `data/hr_attrition_clean.csv`: cleaned data
- `images/dashboard.png`: dashboard screenshot

To run the SQL, I loaded the CSV into DB Browser for SQLite as a table called `employees`. When you import it, make sure number columns like MonthlyIncome and YearsAtCompany are stored as numbers (INTEGER), not text. If they come in as text, the income and tenure bands come out wrong without any error.

## Next

- Rebuild the analysis with PivotTables and add a department slicer
- Check whether overtime still matters when income is the same
- Make a Power BI version
