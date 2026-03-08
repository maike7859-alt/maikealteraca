@echo off
setlocal EnableExtensions EnableDelayedExpansion
title Meu Super Pro - Instalador
cd /d "%~dp0"

:: Cor padrão
color 0B
cls

echo ==============================================================
echo              MEU SUPER PRO - INSTALADOR
echo ==============================================================
echo.

set MIN_NODE_MAJOR=18

:menu
echo.
echo 1 - Instalacao Completa (Recomendado)
echo 2 - Instalar Dependencias
echo 3 - Verificar Sistema
echo 4 - Sair
echo.
set /p opcao=Escolha uma opcao: 

if "%opcao%"=="1" goto install_full
if "%opcao%"=="2" goto install_deps
if "%opcao%"=="3" goto check_system
if "%opcao%"=="4" exit
goto menu

:: ===============================
:: VERIFICAR SISTEMA
:: ===============================
:check_system
cls
echo A verificar sistema...
echo.

where node >nul 2>&1
if errorlevel 1 (
    color 0C
    echo ERRO: Node.js nao esta instalado.
    echo Instale a versao LTS em https://nodejs.org/
    pause
    color 0B
    goto menu
)

for /f "tokens=1 delims=v." %%a in ('node -v') do set NODE_MAJOR=%%a

if !NODE_MAJOR! LSS %MIN_NODE_MAJOR% (
    color 0C
    echo ERRO: Versao do Node inferior a %MIN_NODE_MAJOR%.
    echo Atualize o Node.js.
    pause
    color 0B
    goto menu
)

where npm >nul 2>&1
if errorlevel 1 (
    color 0C
    echo ERRO: npm nao encontrado.
    pause
    color 0B
    goto menu
)

color 0A
echo Sistema OK!
pause
color 0B
goto menu

:: ===============================
:: INSTALAR DEPENDENCIAS
:: ===============================
:install_deps
cls
echo A instalar dependencias...
echo.
call npm install
if errorlevel 1 (
    color 0C
    echo ERRO ao instalar dependencias.
    pause
    color 0B
    goto menu
)

color 0A
echo Dependencias instaladas com sucesso!
pause
color 0B
goto menu

:: ===============================
:: INSTALACAO COMPLETA
:: ===============================
:install_full
cls
echo A iniciar instalacao completa...
echo.

where node >nul 2>&1
if errorlevel 1 goto check_system

call npm install
if errorlevel 1 (
    color 0C
    echo ERRO na instalacao.
    pause
    color 0B
    goto menu
)

if not exist config mkdir config
if not exist certificados mkdir certificados

echo.
set /p db=Deseja configurar a base de dados agora? (S/N): 
if /i "%db%"=="S" (
    if exist scripts\setup-database.js (
        node scripts\setup-database.js
    )
)

color 0A
echo.
echo ==============================================================
echo INSTALACAO CONCLUIDA!
echo ==============================================================
echo.
echo Para iniciar:
echo    npm run server
echo.
echo http://localhost:3001
echo.
pause
color 0B
goto menu