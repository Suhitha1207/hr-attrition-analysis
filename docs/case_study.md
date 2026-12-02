# Why do employees leave? An HR attrition case study

Suhitha Mahendran · Excel and SQL · [GitHub repo](https://github.com/Suhitha1207/hr-attrition-analysis)

## The question

An HR team usually wants to know two things: why are people leaving, and where should we act first? I used IBM's HR attrition dataset to practise answering these the way an HR analyst would.

## The data

- IBM HR Analytics Employee Attrition dataset from [Kaggle](https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset). It is fictional and was made by IBM data scientists.
- 1,470 employees and 35 columns. The Attrition column says Yes if the person left.
- There were no blanks and no duplicate rows. I dropped 3 columns that had the same value for everyone (EmployeeCount, Over18, StandardHours).

## How I did it

1. Checked the data in Excel: row count, unique employee IDs, blanks and duplicates.
2. Added 4 helper columns: AttritionFlag (1 if the person left, 0 if not), income band, tenure band and a job satisfaction label.
3. Built attrition tables with COUNTIFS and a dashboard with 6 charts.
4. Wrote SQL queries with GROUP BY and CASE WHEN to answer the same questions.
5. Looked at overtime and tenure together to find where the risk is highest.

Attrition % for a group = people who left / people in that group.

## What I found

Overall, 237 of 1,470 people left. That is 16.1%.

![HR attrition dashboard](https://raw.githubusercontent.com/Suhitha1207/hr-attrition-analysis/main/images/dashboard.png)

| Factor | Highest attrition | Lowest attrition |
|---|---|---|
| Department | Sales: 20.6% (92 of 446) | R&D: 13.8% (133 of 961) |
| Overtime | Yes: 30.5% (127 of 416) | No: 10.4% (110 of 1,054) |
| Monthly income | Under 3k: 28.6% (113 of 395) | 10k+: 8.9% (25 of 281) |
| Years at company | 0-2 years: 29.8% (102 of 342) | 10+ years: 8.1% (20 of 246) |
| Job satisfaction | Low: 22.8% (66 of 289) | Very High: 11.3% (52 of 459) |
| Job role | Sales Representative: 39.8% (33 of 83) | Research Director: 2.5% (2 of 80) |

People doing overtime left at about 2.9 times the rate of people who were not.

### The biggest risk: overtime in the first two years

| | First 2 years | More than 2 years |
|---|---|---|
| Overtime | 51.0% (53 of 104) | 23.7% (74 of 312) |
| No overtime | 20.6% (49 of 238) | 7.5% (61 of 816) |

Half of the people who were doing overtime in their first two years had left. New joiners without overtime left at 20.6%. This was the most surprising number for me.

### The two riskiest roles are also low paid

Sales Representatives (39.8%) and Laboratory Technicians (23.9%) have the highest attrition. Their median monthly income is 2,579 and 2,886. The median for everyone is 4,919.

## What I would tell HR

1. Look at overtime first, especially for new joiners. Track overtime by team every month.
2. Put more effort into the first two years: proper onboarding, a buddy, and check-ins at 3, 6 and 12 months.
3. Review pay and workload for Sales Representatives and Laboratory Technicians.

## Limits

- The data is fictional, so this shows the method more than facts about a real company.
- These are patterns, not proof of cause. Overtime, low pay and short tenure overlap, and I have not separated their effects yet.
- The income bands are my own choice, and the dataset does not say which currency it uses.

## What I am doing next

- Checking whether overtime still matters when people are in the same income band.
- Rebuilding the analysis with PivotTables and a department slicer.
- Making a Power BI version of the dashboard.

## Tools

Excel (COUNTIFS, IF, helper columns, charts) and SQL (GROUP BY, CASE WHEN), tested in SQLite.
