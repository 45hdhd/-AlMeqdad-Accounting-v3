@echo off
chcp 65001 >nul
echo بناء نظام المقداد المحاسبي (AL-Meqdad ADVERTISING) لنظام Windows...
pip install -r requirements.txt
python tests/test_almeqdad.py || (echo فشلت الاختبارات! & pause & exit /b 1)
pyinstaller --clean --noconfirm almeqdad.spec
echo تم البناء بنجاح: dist\AlMeqdadAccounting\AlMeqdadAccounting.exe
pause
