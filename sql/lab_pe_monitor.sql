/* =====================================================================
   SSMS LAB: Private equity fund monitor
   ---------------------------------------------------------------------
   THE PROJECT
   CalPERS private equity programme as of 31 Mar 2026: 485 active funds, USD 163.0bn committed.
   I recalculated DPI, RVPI and TVPI from cash flows and checked every published multiple: all 401 reconcile
   (84 young funds are 'not meaningful'). Overall TVPI 1.52x, DPI 0.6x.
   WHY IT MATTERS FOR THE JOB
   Private markets teams (LP side) monitor paid-in capital, distributions and NAV, check GP reporting, and
   explain where a programme sits on the J-curve.
   DATA
   CalPERS Private Equity Program Fund Performance Review (calpers.ca.gov), public. Fund table: vintages
   2019-2020 (44 funds). Vintage table: all 485 funds aggregated, USD millions.
   HOW TO USE THIS LAB
   1. Open SSMS and connect to your SQL Server (e.g. localhost\SQLEXPRESS).
   2. Run PART A once (select it, press F5).
   3. Try each question in PART B yourself, then compare with PART C.
   4. Practise the three interview questions in PART D out loud.
   ===================================================================== */
IF DB_ID('PortfolioLab') IS NULL CREATE DATABASE PortfolioLab;
GO
USE PortfolioLab;
GO
/* =========================== PART A  Set up =========================== */
DROP TABLE IF EXISTS dbo.pe_funds;
CREATE TABLE dbo.pe_funds (fund_name NVARCHAR(60) NOT NULL PRIMARY KEY, vintage INT NOT NULL, committed_usd BIGINT NOT NULL,
    cash_in_usd BIGINT NOT NULL, cash_out_usd BIGINT NOT NULL, total_value_usd BIGINT NOT NULL,
    net_irr_reported NVARCHAR(10) NULL, multiple_reported DECIMAL(4,1) NULL);
INSERT INTO dbo.pe_funds VALUES
(N'Advent International GPE IX Limite', 2019, 550000000, 531954569, 212438375, 791207239, N'10.1%', 1.5),
(N'Apollo Investment Fund IX, L.P', 2019, 550000000, 570508294, 393076028, 855352529, N'13.8%', 1.5),
(N'ASF VIII B L.P.', 2020, 300000000, 242449943, 130869931, 331560580, N'10.8%', 1.4),
(N'BE VI ''H'' L.P.', 2019, 392896099, 376217628, 322479009, 691208876, N'15.5%', 1.8),
(N'Blackstone Tactical Opportunities', 2019, 500000000, 511851347, 369882659, 838010240, N'15.3%', 1.6),
(N'California Partners, L.P.', 2020, 1350000000, 677780914, 32541932, 975604048, N'13.8%', 1.4),
(N'Carlyle Europe Partners V, S.C.Sp.', 2019, 166320029, 303667830, 208652745, 315631308, N'1.7%', 1.0),
(N'Cerberus CAL III Partners, L.P.', 2019, 500000000, 504719137, 42879804, 384313921, N'-6.4%', 0.8),
(N'CVC Capital Partners Asia V L.P.', 2020, 200000000, 194906489, 64917814, 288558306, N'12.5%', 1.5),
(N'Forecastle, L.P.', 2020, 925000000, 885518722, 14975521, 1214993633, N'12.0%', 1.4),
(N'Francisco Partners Agility II, L.P', 2020, 50000000, 41800000, 41366222, 89784379, N'25.3%', 2.1),
(N'GCM Grosvenor DEM III, L.P.', 2019, 550000000, 552539405, 309250333, 946563307, N'18.5%', 1.7),
(N'General Atlantic Managed Account', 2020, 1050000000, 992980119, 141808030, 1249556724, N'7.2%', 1.3),
(N'Grandval II, L.P.', 2019, 1050000000, 1029887367, 159053804, 1599757857, N'13.3%', 1.6),
(N'Green Equity Investors VIII, L.P.', 2020, 119970601, 571429840, 651089489, 786002918, N'9.0%', 1.4),
(N'Hellman & Friedman Capital Partner', 2020, 432811370, 716880497, 469769803, 1138186127, N'10.9%', 1.6),
(N'Insight Partners XI, L.P.', 2020, 400000000, 389200000, 37522476, 671282722, N'11.2%', 1.7),
(N'Jade Equity Investors, L.P.', 2020, 155000000, 161854504, 107975253, 259355941, N'17.7%', 1.6),
(N'KKR European Fund V (USD) SCSp', 2020, 300000000, 298549719, 136961430, 422817359, N'9.5%', 1.4),
(N'LongRange Capital Fund I, L.P.', 2020, 1500000000, 1218156192, 570683888, 1601449772, N'13.5%', 1.3),
(N'Oaktree Latigo Investment Fund, L.', 2020, 1000000000, 480000000, 376500000, 695324462, N'10.5%', 1.4),
(N'OHA Black Bear Fund, L.P.', 2020, 1000000000, 260000000, 230198020, 412924972, N'11.5%', 1.6),
(N'PAG Asia III LP', 2019, 380000000, 387406788, 141372329, 525626980, N'8.1%', 1.4),
(N'Permira Growth Opportunities I L.P', 2019, 200000000, 208534441, 105031540, 273303719, N'6.9%', 1.3),
(N'Permira VII L.P.1', 2020, 413625684, 616915990, 362575503, 782626280, N'5.8%', 1.3),
(N'Redwood Opportunities SCSp', 2020, 950000000, 808833527, 194159513, 1200803274, N'12.8%', 1.5),
(N'Samson Partners, L.P.', 2020, 238801883, 172249834, 62412667, 195857634, N'2.7%', 1.1),
(N'Sierra Partners, L.P.', 2020, 150000000, 84348886, 24144518, 71612052, N'-6.6%', 0.8),
(N'Siris Partners IV, L.P.', 2019, 100000000, 116087944, 42737162, 136248961, N'4.2%', 1.2),
(N'SL SPV-2, L.P.', 2019, 28417191, 50590660, 142720569, 217979531, N'30.5%', 4.3),
(N'Stone Point Fund VIII, L.P.', 2020, 325954336, 405953635, 265000517, 619294189, N'10.5%', 1.5),
(N'Summit Partners Growth Equity Fund', 2020, 250000000, 252982330, 103656914, 383570125, N'11.9%', 1.5),
(N'TCV X, L.P.', 2019, 156592057, 131366092, 114386012, 375912363, N'21.5%', 2.9),
(N'Top Castle Sidecar VII, L.P.', 2020, 500000000, 151817449, 70766870, 255945620, N'20.5%', 1.7),
(N'Towerbrook Investors V (Onshore) L', 2019, 400000000, 441530367, 114646522, 733551129, N'14.4%', 1.7),
(N'Towerbrook Structured Opportunitie', 2019, 250000000, 246503375, 167104103, 352054130, N'13.5%', 1.4),
(N'TPG Golden Bear Partners, L.P.', 2019, 500000000, 489702653, 232429854, 785261978, N'11.5%', 1.6),
(N'TPG Healthcare Partners, L.P.', 2019, 100000000, 99729860, 29982508, 134714238, N'9.6%', 1.4),
(N'TPG Partners VIII, L.P.', 2019, 150000000, 389892045, 355478455, 521560309, N'16.9%', 1.3),
(N'Triton Fund V, LP', 2019, 282392309, 275187482, 178863472, 526754901, N'19.0%', 1.9),
(N'VIP IV LP', 2020, 304013398, 286347864, 27975826, 409248385, N'10.6%', 1.4),
(N'Vista Equity Partners Fund VII-Z,', 2019, 400000000, 412259323, 52279871, 453316557, N'2.1%', 1.1),
(N'WCAS XIII, L.P.', 2019, 400000000, 410991237, 268542366, 687189778, N'14.6%', 1.7),
(N'Wigmore Street VI Co-Investment No', 2019, 99070426, 97548164, 106040915, 201117735, N'16.1%', 2.1);
DROP TABLE IF EXISTS dbo.pe_vintages;
CREATE TABLE dbo.pe_vintages (vintage INT PRIMARY KEY, n_funds INT, committed_usdm INT, cash_in_usdm INT, cash_out_usdm INT, total_value_usdm INT);
INSERT INTO dbo.pe_vintages VALUES
(1998, 1, 150, 154, 254, 254),
(2000, 1, 100, 111, 136, 136),
(2001, 2, 700, 768, 1439, 1444),
(2003, 3, 343, 419, 668, 669),
(2004, 1, 127, 127, 220, 220),
(2005, 5, 804, 904, 1492, 1499),
(2006, 12, 3510, 5093, 7823, 7938),
(2007, 23, 6158, 7178, 11024, 11173),
(2008, 13, 3578, 4501, 7795, 8200),
(2009, 3, 630, 662, 755, 941),
(2011, 6, 949, 1286, 2947, 3014),
(2012, 7, 2300, 2748, 3847, 4044),
(2013, 9, 2842, 3803, 5610, 6653),
(2014, 7, 2149, 2517, 3733, 4524),
(2015, 12, 2066, 2294, 4005, 4978),
(2016, 8, 2597, 3075, 3374, 4665),
(2017, 9, 3078, 3238, 3486, 6850),
(2018, 15, 2949, 3940, 3827, 6776),
(2019, 22, 7706, 8139, 4069, 12347),
(2020, 22, 11915, 9911, 4118, 14056),
(2021, 43, 18889, 17036, 5385, 22757),
(2022, 32, 10961, 8650, 752, 11049),
(2023, 71, 32065, 23704, 1281, 36253),
(2024, 75, 25733, 14809, 477, 21841),
(2025, 64, 14443, 3159, 45, 3576),
(2026, 19, 6221, 1920, 0, 2305);
GO
/* Terms: cash_in = paid-in capital; cash_out = distributions; total_value = distributions + remaining value.
   DPI = cash_out / cash_in; RVPI = (total_value - cash_out) / cash_in; TVPI = total_value / cash_in = DPI + RVPI. */

/* =========================== PART B  Questions =========================== */
-- Q1  DPI, RVPI and TVPI for every fund (2 decimals). Watch out for integer division.
-- Q2  Reconcile: TVPI rounded to 1 decimal vs multiple_reported. List mismatches.
-- Q3  Funds where cash_in exceeds committed. Give two possible reasons (hypotheses, not conclusions).
-- Q4  DPI and TVPI by vintage from dbo.pe_vintages: describe the J-curve.
-- Q5  Programme totals and overall DPI and TVPI.
-- Q6  Top 3 and bottom 3 funds by TVPI.

/* =========================== PART C  Answers =========================== */
-- A1
SELECT fund_name, vintage,
       CAST(1.0 * cash_out_usd / cash_in_usd AS DECIMAL(6,2)) AS dpi,
       CAST(1.0 * (total_value_usd - cash_out_usd) / cash_in_usd AS DECIMAL(6,2)) AS rvpi,
       CAST(1.0 * total_value_usd / cash_in_usd AS DECIMAL(6,2)) AS tvpi
FROM dbo.pe_funds ORDER BY tvpi DESC;
-- A2  Expect 0 rows: all 44 reconcile (all 401 funds with a published multiple reconcile).
SELECT fund_name, multiple_reported, ROUND(1.0 * total_value_usd / cash_in_usd, 1) AS tvpi_calc
FROM dbo.pe_funds WHERE multiple_reported IS NOT NULL AND ROUND(1.0 * total_value_usd / cash_in_usd, 1) <> multiple_reported;
-- A3  Possible reasons: recallable distributions reinvested; fees outside the commitment; a non-dollar commitment
--     shown at today's FX rate. Confirm with the fund documents before concluding.
SELECT fund_name, vintage, committed_usd, cash_in_usd, CAST(100.0 * cash_in_usd / committed_usd AS DECIMAL(6,1)) AS pct_called
FROM dbo.pe_funds WHERE cash_in_usd > committed_usd ORDER BY pct_called DESC;
-- A4  Newer vintages have DPI near zero: money is called first and returned years later.
SELECT vintage, n_funds, CAST(1.0 * cash_out_usdm / NULLIF(cash_in_usdm,0) AS DECIMAL(5,2)) AS dpi,
       CAST(1.0 * total_value_usdm / NULLIF(cash_in_usdm,0) AS DECIMAL(5,2)) AS tvpi
FROM dbo.pe_vintages ORDER BY vintage;
-- A5  (vintage totals are rounded to USD millions, so sums can differ by 1-2m from the fund-level total)
SELECT SUM(n_funds) AS funds, SUM(committed_usdm) AS committed, SUM(cash_in_usdm) AS cash_in, SUM(cash_out_usdm) AS cash_out,
       SUM(total_value_usdm) AS total_value, CAST(1.0 * SUM(cash_out_usdm) / SUM(cash_in_usdm) AS DECIMAL(5,2)) AS dpi,
       CAST(1.0 * SUM(total_value_usdm) / SUM(cash_in_usdm) AS DECIMAL(5,2)) AS tvpi
FROM dbo.pe_vintages;
-- A6
WITH t AS (SELECT fund_name, CAST(1.0 * total_value_usd / cash_in_usd AS DECIMAL(6,2)) AS tvpi FROM dbo.pe_funds)
SELECT * FROM (SELECT TOP 3 *, 'Top' AS grp FROM t ORDER BY tvpi DESC) a
UNION ALL SELECT * FROM (SELECT TOP 3 *, 'Bottom' AS grp FROM t ORDER BY tvpi ASC) b;

/* =========================== PART D  Interview practice ===========================
   Q1. DPI or TVPI: which matters more to an LP?
   Model answer: Both, for different questions. TVPI includes unrealised value reported by the manager; DPI is cash actually returned. A programme with TVPI 1.52x but DPI 0.6x has made money on paper, but only about 60 cents per dollar has come back as cash, which matters for liquidity and for trusting the valuations.

   Q2. Why might paid-in capital exceed the commitment?
   Model answer: Recallable distributions that were reinvested, fees charged outside the commitment, or a commitment in another currency shown at today's exchange rate. In the 2019-2020 vintages 19 of 44 funds show this. I would flag them and check the fund documents rather than assume an error.

   Q3. Explain the J-curve using your data.
   Model answer: Early on, capital is called and fees paid before investments mature, so DPI is near zero: 2023-2026 vintages have DPI of 0.00-0.05x. Older vintages from 2005-2008 have DPI around 1.5-1.7x, close to their TVPI, because most value has been realised.

   ================================================================================== */
