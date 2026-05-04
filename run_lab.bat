@echo off
call .venv\Scripts\activate
echo Dang mo Jupyter Lab...
echo Vui long copy duong link co dang http://localhost:8888/lab va dan vao trinh duyet (Chrome/Edge/Coccoc) de bat dau code.
jupyter lab --notebook-dir=notebooks --ServerApp.token="" --no-browser
pause
