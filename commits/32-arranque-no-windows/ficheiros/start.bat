@echo off
setlocal
title NEXO

where node.exe >nul 2>&1
if errorlevel 1 goto :node_missing
where npm.cmd >nul 2>&1
if errorlevel 1 goto :node_missing

pushd "%~dp0frontend" || goto :failed
if not exist "node_modules\.bin\vite.cmd" (
    echo A instalar dependencias da interface...
    call npm.cmd ci --no-fund --no-audit
    if errorlevel 1 goto :failed
)
popd

pushd "%~dp0backend" || goto :failed
node -e "require.resolve('express'); require.resolve('embedded-postgres')" >nul 2>&1
if errorlevel 1 (
    echo A instalar dependencias da API e da base de dados local...
    call npm.cmd ci --include=dev --no-fund --no-audit
    if errorlevel 1 goto :failed
)
node start-local.js %*
if errorlevel 1 goto :failed
popd
exit /b 0

:node_missing
echo Instala o Node.js 24 com npm e volta a abrir o start.bat.
pause
exit /b 1

:failed
echo.
echo O NEXO nao conseguiu arrancar. Consulta a mensagem acima.
pause
exit /b 1
