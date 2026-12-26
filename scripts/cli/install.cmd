@echo off
setlocal DisableDelayedExpansion
set "PSModulePath=%SystemRoot%\System32\WindowsPowerShell\v1.0\Modules"
set "AZL_MODE=%~1"
echo Installing AzLRoute Local for Windows x64...
powershell.exe -NoLogo -NoProfile -NonInteractive -Command "$ErrorActionPreference='Stop'; if (-not [Environment]::Is64BitOperatingSystem) { throw 'Windows x64 required' }; $tmp=Join-Path $env:TEMP ([guid]::NewGuid().ToString()+'.zip'); $dir=Join-Path $env:LOCALAPPDATA 'AzLRoute\bin'; try { [Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -UseBasicParsing -Uri 'https://github.com/azrilmln/AzLRoute/releases/download/v1.0.0-local.1/AzLRoute-Local-windows-x64.zip' -OutFile $tmp; if ((Get-FileHash -LiteralPath $tmp -Algorithm SHA256).Hash -ne 'B34EC43E8294C2264E66DCDCF051DA6F40F8AC52EB89563922B1E95B300C9C4E') {throw 'Archive checksum mismatch'}; Expand-Archive -LiteralPath $tmp -DestinationPath $dir -Force; if ($env:AZL_MODE -ne '/portable') { $p=[Environment]::GetEnvironmentVariable('Path','User'); if (($p -split ';') -notcontains $dir) { [Environment]::SetEnvironmentVariable('Path',(($p+';'+$dir).Trim(';')),'User') } } } finally { if(Test-Path -LiteralPath $tmp){Remove-Item -LiteralPath $tmp} }"
if errorlevel 1 exit /b 1
endlocal
set "PATH=%LOCALAPPDATA%\AzLRoute\bin;%PATH%"
"%LOCALAPPDATA%\AzLRoute\bin\azlway.exe" --version
if errorlevel 1 exit /b 1
echo Ready. Run azlway in CMD and open the private link it prints.
exit /b 0
