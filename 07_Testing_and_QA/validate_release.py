#!/usr/bin/env python3
"""Independent CSV and package-static checks, not Power BI/MySQL runtime verification."""
import csv, zipfile, json, sys
from pathlib import Path
from collections import Counter
ROOT=Path(__file__).resolve().parents[1]
DATA=ROOT/'05_Implementation/data/analysis_ready'
fail=[]; ok=[]
def check(pred,label):
 (ok if pred else fail).append(label)
 print(('PASS' if pred else 'FAIL')+' | '+label)
def rows(name):
 with open(DATA/name,encoding='utf-8-sig',newline='') as f:return list(csv.DictReader(f))
try:
 core=rows('core/fact_production_population_reporting_2018_2024.csv')
 src=rows('core/fact_governorate_water_population_2018_2024.csv')
 check(len(core)==189,'Core: exactly 189 records')
 check(len(src)==189,'Source/audit Core: exactly 189 records')
 yrs={int(r['reference_year']) for r in core}
 gov={r['governorate'] for r in core}
 check(yrs==set(range(2018,2025)),'Seven reference years 2018–2024')
 check(len(gov)==27,'27 unique governorates')
 check(len({(r['governorate'],r['reference_year']) for r in core})==189,'Unique governorate-year pairs')
 check(all(float(r['total_water_produced_mcm'])>0 and int(r['population_estimate'])>0 for r in core),'No null/zero production and population')
 check(sum(not r['production_yoy_pct'] for r in core if int(r['reference_year'])==2018)==27,'2018 YoY blank for all 27 governors')
 check(sum(bool(r['production_yoy_pct']) for r in core if int(r['reference_year'])>2018)==162,'162 valid 2019–2024 YoY fields')
 agg=lambda yr,k:sum(float(r[k]) for r in core if int(r['reference_year'])==yr)
 v18=agg(2018,'total_water_produced_mcm');v24=agg(2024,'total_water_produced_mcm')
 p18=agg(2018,'population_estimate');p24=agg(2024,'population_estimate')
 pr=100*(v24/v18-1);pop=100*(p24/p18-1)
 pc18=v18*1e6/p18;pc24=v24*1e6/p24; ref=v18*p24/p18; gap=ref-v24
 check(abs(v18-8751.54)<0.015 and abs(v24-9404.60)<0.015,'HCWW 2018/2024 production totals')
 check(abs(p18-96279000)<1 and abs(p24-105914499)<1,'Population 2018/2024 totals')
 check(abs(pr-7.46)<0.02 and abs(pop-10.01)<0.02,'Production and population growth rates')
 check(abs(pc18-90.90)<0.03 and abs(pc24-88.79)<0.03,'Produced per resident values')
 check(abs(gap-222.8)<0.15,'2018-based net national benchmark gap')
 wash=rows('supplementary/fact_wash_household_survey_2021.csv')
 sdg=rows('supplementary/fact_sdg6_localization_2023.csv')
 check(sum(x['survey_included']=='1' for x in wash)==26,'WASH 2021: 26 governors included')
 check(sum(x['sdg6_score_available']=='1' for x in sdg)==26,'SDG6 2023: 26 scores available')
 sewage=rows('supplementary/fact_national_treated_sewage_2018_2024.csv')
 row=next(x for x in sewage if x['fiscal_year']=='2023/2024')
 check(abs(float(row['treated_sewage_mcm'])-5607.5)<0.1 and abs(float(row['treated_to_collective_pct'])-89.3)<0.05,'FY2023/24 treated and collected ratio')
 reuse=rows('supplementary/fact_agricultural_drainage_reuse_national_2018_2023.csv')
 row=next(x for x in reuse if x['year']=='2023')
 check(abs(float(row['agricultural_drainage_reuse_mcm'])-7515)<1,'2023 drainage reuse')
 pbix=ROOT/'06_Power_BI/Egypt_Water_Analytics_Final.pbix'
 with zipfile.ZipFile(pbix) as z:
  check(z.testzip() is None,'Final PBIX ZIP package CRC checks')
  pages=[json.loads(z.read(x))['displayName'].strip() for x in z.namelist() if x.endswith('/page.json')]
  needed={'Home','Executive Overview','Governorate Insights','Growth & Priorities','WASH & SDG6','Sustainability Context','Gap Decomposition','Evidence-Based Prioritization','Overview_Tooltip'}
  check(set(pages)==needed,'Latest PBIX includes 9 expected internal pages (7 analytical + Home + Tooltip)')
 check((ROOT/'09_Presentation/Egypt_Water_Analytics_Final_Defense_2026.pptx').is_file(),'Final PPTX is packaged')
 check((ROOT/'10_Infographic/DEPI_Egypt_Water_Roadmap_2560x1440.png').is_file(),'DEPI infographic is packaged')
except Exception as e:
 fail.append('Unhandled validation error: '+repr(e));print('FAIL |',repr(e))
print('\nRESULT: '+str(len(ok))+' passed, '+str(len(fail))+' failed')
if fail: sys.exit(1)
