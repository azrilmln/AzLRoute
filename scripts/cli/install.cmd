@echo off
setlocal EnableExtensions DisableDelayedExpansion
set "PSModulePath=%SystemRoot%\System32\WindowsPowerShell\v1.0\Modules"
set "AZL_URL=https://github.com/azrilmln/AzLRoute/releases/download/v1.3.1"
set "AZL_INSTALL=%TEMP%\AzLRoute-%RANDOM%-%RANDOM%-%RANDOM%"
set "AZL_BIN=%LOCALAPPDATA%\AzLRoute\bin"
if /I "%~1"=="/portable" (set "AZL_PORTABLE=yes") else (set "AZL_PORTABLE=no")
if /I not "%PROCESSOR_ARCHITECTURE%"=="AMD64" if /I not "%PROCESSOR_ARCHITEW6432%"=="AMD64" (
  echo This release requires Windows x64.
  exit /b 1
)
mkdir "%AZL_INSTALL%" || exit /b 1
echo AzLRoute Full 1.3.1 - close previous AzLRoute windows before installation.
echo [1/3] Downloading and checking the Windows launcher...
"%SystemRoot%\System32\curl.exe" --proto "=https" --proto-redir "=https" -fsSL --retry 3 "%AZL_URL%/azlway.exe" -o "%AZL_INSTALL%\azlway.exe" || goto fail
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -NonInteractive -Command "$ErrorActionPreference='Stop'; if((Get-FileHash -LiteralPath (Join-Path $env:AZL_INSTALL 'azlway.exe') -Algorithm SHA256).Hash -ne 'FC9BA956570D717C386D5B436B6160A5ACC0FEB994367630FF20A124C9DD9710'){throw 'Invalid launcher checksum'}" || goto fail
echo [2/3] Checking runtime. Initial setup downloads around 810 MB and may take several minutes.
"%AZL_INSTALL%\azlway.exe" --setup || goto fail
echo [3/3] Checking the installed launcher.
"%AZL_BIN%\azlway.exe" --version || goto fail
if /I "%AZL_PORTABLE%"=="no" (
  "%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -NonInteractive -Command "$ErrorActionPreference='Stop'; $key=[Microsoft.Win32.Registry]::CurrentUser.OpenSubKey('Environment',$true); $old=[string]$key.GetValue('Path','',[Microsoft.Win32.RegistryValueOptions]::DoNotExpandEnvironmentNames); if(($old -split ';') -notcontains $env:AZL_BIN){[Environment]::SetEnvironmentVariable('Path',($old.TrimEnd(';')+';'+$env:AZL_BIN).TrimStart(';'),'User')}; $key.Close()" || goto fail
)
call :cleanup
endlocal
set "PATH=%LOCALAPPDATA%\AzLRoute\bin;%PATH%"
echo Ready. Use azlway to start, azlway login for GitHub, or azlway status to verify.
exit /b 0
:fail
echo Installation failed. Check free space, connection and whether AzLRoute is still running.
call :cleanup
exit /b 1
:cleanup
if exist "%AZL_INSTALL%\part.bin" del /q "%AZL_INSTALL%\part.bin"
if exist "%AZL_INSTALL%\engine.zip" del /q "%AZL_INSTALL%\engine.zip"
if exist "%AZL_INSTALL%\azlway.exe" del /q "%AZL_INSTALL%\azlway.exe"
rmdir "%AZL_INSTALL%"
exit /b 0
