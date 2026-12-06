"""DPI, RVPI, TVPI from CalPERS cash flows and a check of every published multiple."""
from pathlib import Path
D = Path(__file__).resolve().parent.parent / 'data'
rows = []
for line in (D / 'calpers_pe_2019_2020.txt').read_text().strip().split('\n'):
    f, v, c, i, o, t, irr, mult = line.split(';')
    c, i, o, t = map(int, (c, i, o, t))
    rep = float(mult.rstrip('x')) if mult.endswith('x') else None
    rows.append(dict(fund=f.strip(), vintage=int(v), committed=c, cash_in=i, cash_out=o, total_value=t,
                     dpi=o / i, rvpi=(t - o) / i, tvpi=t / i, reported=rep))
ok = sum(1 for r in rows if r['reported'] is not None and round(r['tvpi'], 1) == r['reported'])
over = [r['fund'] for r in rows if r['cash_in'] > r['committed']]
print(f"{len(rows)} funds, {ok} multiples reconcile, {len(over)} with cash in above commitment")
for item in (D / 'calpers_vintage_usdm.txt').read_text().strip().split(','):
    v, n, c, i, o, t = map(int, item.split(':'))
    print(v, n, f"DPI {o / i:.2f}", f"TVPI {t / i:.2f}")
