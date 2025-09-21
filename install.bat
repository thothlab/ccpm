@echo off
setlocal enabledelayedexpansion

REM CCPM Universal Installation Script
REM Поддерживает установку с GitHub или из локального каталога

set REPO_URL=https://github.com/thothlab/ccpm.git
if "%~1"=="" (
    set TARGET_DIR=%cd%
) else (
    set TARGET_DIR=%~1
)

if "%~1"=="--help" goto :show_help
if "%~1"=="-h" goto :show_help
if "%~1"=="--github" goto :install_github
if "%~1"=="--local" goto :install_local

REM Интерактивный режим
if not "%~1"=="" (
    if not "%~1:~0,2%"=="--" (
        set TARGET_DIR=%~1
    )
)
goto :choose_method

:show_help
echo 🚀 CCPM Universal Installation Script
echo ======================================
echo.
echo Использование:
echo   %~nx0 [target_directory]           # Интерактивный режим
echo   %~nx0 --github [target_directory]  # Установка с GitHub
echo   %~nx0 --local [target_directory]   # Установка из локального каталога
echo   %~nx0 --help                       # Показать эту справку
echo.
echo Параметры:
echo   target_directory  Целевой каталог для установки (по умолчанию: текущий)
echo.
goto :eof

:install_github
if not "%~2"=="" set TARGET_DIR=%~2
echo 🌐 Установка CCPM с GitHub...
echo Клонирование репозитория из %REPO_URL%...
echo.

REM Создаем временный каталог
set TEMP_DIR=%TEMP%\ccpm_%RANDOM%

git clone %REPO_URL% "%TEMP_DIR%"

if %ERRORLEVEL% EQU 0 (
    echo ✅ Клонирование успешно завершено.

    REM Создаем целевой каталог если нужно
    if not exist "%TARGET_DIR%" (
        echo 📁 Создаем целевой каталог: %TARGET_DIR%
        mkdir "%TARGET_DIR%"
    )

    REM Копируем файлы
    echo 📋 Копируем CCPM файлы...
    xcopy "%TEMP_DIR%\.claude" "%TARGET_DIR%\.claude\" /E /I /Q >nul
    copy "%TEMP_DIR%\README.md" "%TARGET_DIR%\" >nul 2>&1
    copy "%TEMP_DIR%\CCPM_README.md" "%TARGET_DIR%\" >nul 2>&1
    copy "%TEMP_DIR%\CCPM_README-ru.md" "%TARGET_DIR%\" >nul 2>&1

    REM Удаляем временный каталог
    rmdir /s /q "%TEMP_DIR%" >nul 2>&1
    echo 🧹 Временные файлы удалены.

    goto :show_success
) else (
    echo ❌ Ошибка: Не удалось клонировать репозиторий.
    echo Проверьте подключение к интернету и попробуйте снова.
    rmdir /s /q "%TEMP_DIR%" >nul 2>&1
    exit /b 1
)

:install_local
if not "%~2"=="" set TARGET_DIR=%~2
echo 🏠 Установка CCPM из локального каталога...
echo.

REM Проверяем наличие .claude каталога
if not exist ".claude" (
    echo ❌ Ошибка: .claude каталог не найден
    echo Запустите скрипт из каталога CCPM или используйте --github
    exit /b 1
)

echo 📁 Целевой каталог: %TARGET_DIR%

REM Создаем целевой каталог если нужно
if not exist "%TARGET_DIR%" (
    echo 📁 Создаем целевой каталог...
    mkdir "%TARGET_DIR%"
)

REM Проверяем, не устанавливаем ли в тот же каталог
for %%i in ("%TARGET_DIR%") do set FULL_TARGET=%%~fi
for %%i in ("%cd%") do set FULL_CURRENT=%%~fi
if "%FULL_TARGET%"=="%FULL_CURRENT%" (
    echo ❌ Ошибка: Нельзя установить в тот же каталог
    echo Укажите другой целевой каталог
    exit /b 1
)

REM Копируем файлы
echo 📋 Копируем CCPM...
xcopy ".claude" "%TARGET_DIR%\.claude\" /E /I /Q >nul
copy "README.md" "%TARGET_DIR%\" >nul 2>&1
copy "CCPM_README.md" "%TARGET_DIR%\" >nul 2>&1
copy "CCPM_README-ru.md" "%TARGET_DIR%\" >nul 2>&1

echo ✅ Локальная установка завершена!
goto :show_success

:choose_method
echo 🚀 CCPM Installation
echo ====================
echo.
echo Выберите способ установки:
echo 1) 🌐 Установить с GitHub (рекомендуется)
echo 2) 🏠 Установить из локального каталога
echo 3) ❌ Отмена
echo.

:choose_loop
set /p choice="Введите номер (1-3): "

if "%choice%"=="1" (
    call :install_github
    goto :show_success
) else if "%choice%"=="2" (
    call :install_local
    goto :show_success
) else if "%choice%"=="3" (
    echo Установка отменена.
    goto :eof
) else (
    echo Неверный выбор. Введите 1, 2 или 3.
    goto :choose_loop
)

:show_success
echo.
echo 🎯 Следующие шаги:
if not "%TARGET_DIR%"=="%cd%" (
    echo    cd "%TARGET_DIR%"
)
echo    /pm:init-local
echo    /pm:help-local
echo.
echo 📖 Документация:
echo    README.md - Быстрый старт
echo    CCPM_README.md - Полная документация
echo.
echo 🎉 CCPM установлен успешно!
goto :eof