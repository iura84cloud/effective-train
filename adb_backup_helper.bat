@echo off
chcp 65001 >nul
echo ============================================
echo   IuraM Backup v2.0 - Помощник ADB (ПК)
echo   Автор приложения: IuraM
echo ============================================
echo.

where adb >nul 2>nul
if %errorlevel% neq 0 (
    echo [!] ADB не найден в PATH. Установите Android Platform Tools.
    pause
    exit /b 1
)

echo [1] Подключенные устройства:
adb devices
echo.
echo Выберите действие:
echo 1 - Полный ADB-бэкап (.ab)
echo 2 - Скопировать все ZIP-бэкапы IuraMBackups с телефона на ПК
echo 3 - Включить Wi-Fi ADB (порт 5555)
echo 4 - Вывести список сторонних приложений
echo 5 - Выход
set /p CHOICE=Введите номер: 

if "%CHOICE%"=="1" (
    set FNAME=IuraM_full_backup_%date:~-4%%date:~3,2%%date:~0,2%.ab
    echo Подтвердите бэкап на экране телефона...
    adb backup -apk -shared -all -f "%FNAME%"
    echo Готово: %FNAME%
) else if "%CHOICE%"=="2" (
    adb pull /sdcard/Android/data/com.iuram.backup/files/IuraMBackups .\IuraMBackups_PC
    echo Готово!
) else if "%CHOICE%"=="3" (
    adb tcpip 5555
    echo Теперь подключитесь: adb connect ^<IP_ТЕЛЕФОНА^>:5555
) else if "%CHOICE%"=="4" (
    adb shell pm list packages -3
)
echo.
pause
