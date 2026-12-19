# HR Employee Turnover: SQL Analysis

A small SQL project to practise the queries I learned in the Google Data Analytics certificate. I used the same HR dataset as in my [Salifort Motors project](https://github.com/MehrdadShadan/salifort-employee-retention), but this time I answered the business questions with **SQL only** (SQLite).

**Question:** Which employees leave the company, and what do they have in common?

## Data

- `HR_capstone_dataset.csv` from the Google Advanced Data Analytics course, based on the [HR Analytics and Job Prediction](https://www.kaggle.com/datasets/mfaisalqureshi/hr-analytics-and-job-prediction) dataset on Kaggle.
- 14,999 rows, one row per employee. The column `left` is 1 if the employee left.
- The data file is not in this repo. Download it from the link above and save it as `data/HR_capstone_dataset.csv`.

## What I did

1. Loaded the CSV into a SQLite database (`load_data.py`).
2. Checked the data: 3,008 rows were exact duplicates, so I removed them with a `SELECT DISTINCT` view. **11,991 employees** were left.
3. Wrote 10 queries in [`sql/analysis.sql`](sql/analysis.sql), using `GROUP BY`, `CASE WHEN`, a subquery, a view and a `RANK()` window function.

## Results

**Overall turnover: 16.6%** (1,991 of 11,991 employees left).

**Number of projects:** both too few and too many projects go with leaving.

| Projects | Employees | Turnover |
|---|---|---|
| 2 | 1,582 | 54.2% |
| 3 | 3,520 | 1.1% |
| 4 | 3,685 | 6.4% |
| 5 | 2,233 | 15.4% |
| 6 | 826 | 44.9% |
| 7 | 145 | 100.0% |

**Monthly hours:** people working under 150 h or 250+ h a month left the most (26.1% and 28.9%), compared with about 9–10% for normal hours.

**Salary:** turnover was 20.5% for low salary, 14.6% for medium and 4.8% for high.

**Tenure:** most people who left had been there 3–6 years; turnover peaks at 5 years (45.4%). Nobody with 7+ years left.

**Satisfaction:** employees who left had an average satisfaction of 0.44, compared with 0.67 for those who stayed. Their evaluation scores were the same (0.72).

**Departments:** the differences are small (11.9% to 18.8%). HR has the highest turnover, and management and R&D the lowest.

## Conclusion

Turnover is linked mostly to **workload** (number of projects and hours) and **satisfaction**, not to department. Employees who left were evaluated as well as those who stayed, so the company is losing good people. HR could look at limiting very high workloads and checking in with employees around 4–5 years of tenure.

## How to run

```bash
pip install pandas
python load_data.py     # creates hr.db
python run_queries.py   # runs every query in sql/analysis.sql
```

You can also open `hr.db` in any SQLite tool (for example DB Browser for SQLite) and run the queries there.

## Tools

SQL (SQLite), Python (pandas) for loading the CSV
