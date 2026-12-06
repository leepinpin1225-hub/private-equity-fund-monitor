# Private Equity Fund Monitor (CalPERS)

**Interactive page:** https://leepinpin1225-hub.github.io/#p4

An LP's view of a private equity programme: are the reported multiples consistent with the cash flows, how much cash has come back, and which funds need a closer look?

## Findings (CalPERS, as of 31 Mar 2026)

| Measure | Result |
|---|---|
| Active funds | 485 |
| Committed / paid in | USD 163.0bn / USD 130.1bn |
| TVPI (total value / paid in) | **1.52x** |
| DPI (cash back / paid in) | **0.6x**: about 60 cents per dollar returned as cash |
| Published multiples that reconcile to (cash out + remaining value) / cash in | **all 401** (84 young funds not meaningful) |
| 2019-2020 funds with paid-in above commitment | 19 of 44, flagged for review |

| Vintage | Funds | DPI | TVPI |
|---|---|---|---|
| 2003 | 3 | 1.59x | 1.60x |
| 2005 | 5 | 1.65x | 1.66x |
| 2006 | 12 | 1.54x | 1.56x |
| 2007 | 23 | 1.54x | 1.56x |
| 2008 | 13 | 1.73x | 1.82x |
| 2009 | 3 | 1.14x | 1.42x |
| 2011 | 6 | 2.29x | 2.34x |
| 2012 | 7 | 1.40x | 1.47x |
| 2013 | 9 | 1.48x | 1.75x |
| 2014 | 7 | 1.48x | 1.80x |
| 2015 | 12 | 1.75x | 2.17x |
| 2016 | 8 | 1.10x | 1.52x |
| 2017 | 9 | 1.08x | 2.12x |
| 2018 | 15 | 0.97x | 1.72x |
| 2019 | 22 | 0.50x | 1.52x |
| 2020 | 22 | 0.42x | 1.42x |
| 2021 | 43 | 0.32x | 1.34x |
| 2022 | 32 | 0.09x | 1.28x |
| 2023 | 71 | 0.05x | 1.53x |
| 2024 | 75 | 0.03x | 1.47x |
| 2025 | 64 | 0.01x | 1.13x |
| 2026 | 19 | 0.00x | 1.20x |

## Repository

```
data/calpers_pe_2019_2020.txt   44 funds, exact USD figures
data/calpers_vintage_usdm.txt   all 485 funds by vintage, USD millions
src/pe_monitor.py               multiples, reconciliation, exceptions
sql/lab_pe_monitor.sql          SSMS lab with interview practice
```

## Limitations

Vintage totals are rounded to USD millions. Paid-in above commitment is a flag to investigate, not a finding of error. Net IRR is as published; I did not recompute it (dated cash flows are not public).

## Source

CalPERS Private Equity Program Fund Performance Review, calpers.ca.gov.

Built with Python and T-SQL, with Claude as a coding assistant. Every figure was checked against its source file.

Pin-Hsuan (Jane) Lee, University of Warwick
