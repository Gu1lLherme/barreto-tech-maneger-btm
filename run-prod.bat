@echo off
setlocal

pushd "%~dp0backend" >nul

if exist ".env" (
  for /f "usebackq eol=# tokens=1,* delims==" %%A in (".env") do set "%%A=%%B"
)

if /I "%~1"=="clean" (
  call .\mvnw.cmd clean spring-boot:run -Pprod
) else (
  call .\mvnw.cmd spring-boot:run -Pprod
)

set "EXIT_CODE=%ERRORLEVEL%"
popd >nul
exit /b %EXIT_CODE%
