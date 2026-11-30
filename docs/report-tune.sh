#!/usr/bin/env bash
# build + convert + report the page count for a given set of layout knobs
set -u
cd /scratch/work/report
export BODY_SP=$1 PARA_AFTER=$2 SEC_BEFORE=$3 SEC_AFTER=$4 FIG_SCALE=$5 TBL_GAP=$6
python build_report.py >/dev/null 2>&1
rm -f KLU_Capstone_Final_Report_Deterministic_E2E.pdf
soffice --headless --convert-to pdf --outdir . KLU_Capstone_Final_Report_Deterministic_E2E.docx >/dev/null 2>&1
python -c "import pymupdf;print('BODY_SP=$1 PARA_AFTER=$2 SEC_BEFORE=$3 FIG_SCALE=$5 ->', pymupdf.open('KLU_Capstone_Final_Report_Deterministic_E2E.pdf').page_count, 'pages')"
