@echo off
echo [1/4] Dang tao moi truong ao .venv...
python -m venv .venv

echo [2/4] Dang cai dat thu vien (co the mat vai phut)...
call .venv\Scripts\activate
pip install -r requirements.txt
jupytext --to notebook notebooks/*.py

echo [3/4] Dang chay smoke test...
python scripts\verify_lite.py

echo [4/4] Dang tao du lieu mau...
python scripts\generate_data_lite.py

echo.
echo ========================================================
echo HOAN TAT SETUP!
echo Vui long chay file "run_lab.bat" de mo giao dien lam bai.
echo ========================================================
pause
