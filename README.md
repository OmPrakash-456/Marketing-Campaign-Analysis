# Marketing Campaign Analysis

Internship analysis of the supplied iFood data. Run from the repository root with Python 3.11+:

```sh
python -m pip install -r requirements.txt
jupyter nbconvert --to notebook --execute --inplace marketing_campaign_analysis.ipynb
```

Alternatively open the notebook in Jupyter and Run All. The notebook rebuilds the SQLite database, cleaning log, analysis CSVs and four charts from the raw CSV. The three-page manager PDF is included at `reports/Marketing_Campaign_Report.pdf`. The targeting CSV includes the exploratory Q4/no-children pilot, and the segment CSV includes sample sizes and Wilson intervals for complement rates. SQL is in `queries.sql`; automated parity checks run in the notebook. Rates use Wilson 95% intervals; campaign comparisons use paired exact McNemar tests with Holm correction. Segment selection uses the assignment's nominal chi-square rule and a minimum expected cell count of five. All 2,240 customers are retained; missing or suspect demographics are unknown. Age bands, tenure bands and income outlier fence are analyst assumptions. Targeting uses the union of qualifying segments, without duplicate contacts. The historical scenario is not an independent forecast.

Data dictionary: https://github.com/nailson/ifood-data-business-analyst-test/blob/master/dictionary.png

Review permission to redistribute the raw dataset before publishing publicly.
