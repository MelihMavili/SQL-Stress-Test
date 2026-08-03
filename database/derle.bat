@echo off
echo =======================================================
echo SQL Stress Test - Pro Master : EXE Derleme Araci
echo =======================================================
echo.

:: 1. Temizlik Asamasi
echo [BILGI] Eski derleme dosyalari temizleniyor...
if exist build rmdir /s /q build
if exist dist rmdir /s /q dist
echo.

:: 2. Derleme Asamasi (Python uzerinden modul olarak cagiriyoruz)
echo [BILGI] Python uzerinden PyInstaller tetikleniyor, lutfen bekleyin...
echo.
python -m PyInstaller --noconsole --onedir --name "SQL_Stres_Test_ProMaster" --icon="app_icon.ico" --add-data "diskspd.exe;." --add-data "app_icon.ico;."  --hidden-import customtkinter --hidden-import pyodbc --hidden-import openpyxl --hidden-import sqlalchemy --add-data "Orbitron.ttf;." main.py
echo.
echo =======================================================
echo ISLEM TAMAMLANDI!
echo =======================================================
echo Eger islem basarili olduysa "dist" klasoru olusmustur.
echo Hata verdiyse yukaridaki kirmizi/beyaz metinleri inceleyebilirsiniz.
echo.
pause