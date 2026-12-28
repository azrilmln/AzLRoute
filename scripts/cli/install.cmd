@echo off
setlocal EnableExtensions DisableDelayedExpansion
set "PSModulePath=%SystemRoot%\System32\WindowsPowerShell\v1.0\Modules"
set "AZL_URL=https://github.com/azrilmln/AzLRoute/releases/download/v1.1.0"
set "AZL_INSTALL=%TEMP%\AzLRoute-%RANDOM%-%RANDOM%-%RANDOM%"
set "AZL_BIN=%LOCALAPPDATA%\AzLRoute\bin"
if /I "%~1"=="/portable" (set "AZL_PORTABLE=yes") else (set "AZL_PORTABLE=no")
if /I not "%PROCESSOR_ARCHITECTURE%"=="AMD64" if /I not "%PROCESSOR_ARCHITEW6432%"=="AMD64" (
  echo This release requires Windows x64.
  exit /b 1
)
mkdir "%AZL_INSTALL%" || exit /b 1
echo AzLRoute Full 1.1.0 - close previous AzLRoute windows before installation.
echo [1/3] Downloading and checking the Windows launcher...
"%SystemRoot%\System32\curl.exe" --proto "=https" --proto-redir "=https" -fsSL --retry 3 "%AZL_URL%/azlway.exe" -o "%AZL_INSTALL%\azlway.exe" || goto fail
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -NonInteractive -Command "$ErrorActionPreference='Stop'; if((Get-FileHash -LiteralPath (Join-Path $env:AZL_INSTALL 'azlway.exe') -Algorithm SHA256).Hash -ne '0939B556A80CA21BC0528DDAA81FD11A744F6438982A63861388D041882AB3EB'){throw 'Invalid launcher checksum'}" || goto fail
echo [2/3] Downloading the engine, Node.js and full dashboard. Allow several minutes.
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -NonInteractive -Command "$ErrorActionPreference='Stop'; $checks='D89868F0140245D099D1234C86BA5EC1E4ECF157342F14F0C6C4FF5491CA25BC,282044B58FD53BEF4537A06E880ED07972B94FF9A293C2850584595F7CA11FD4,3280C732F22A08A504293353D725743B3F8CDADFDA66DA545F04118963FB32BB,92189E53785D2A998C892C7ED0E9067C484BF7B0F5C11EE202625B7BB98E04F3,1E2B83EA36CC2C634CC03A7FC3ACF79B8C2EBE9D15346D8F33B903A8EDA4CBC5,9446B81178FB1A074FF6A34C4BB21817F159A9542532AED27D610CF06B318B43,EAE7A0B603525F9FE2E3B72FF6A1F7F5A69536ACAFE6F359155E216825D055C5,DAECF749C180B850D17DC9C413BF959BA884C9399489CCD0C95B5754EB0BFD07,AFF0FAE19076A8A84B2F7B6A571D3C6CF33258E1DE024027D60A3DD5F67A8734,5551DBB003B60F4F8E90271F1DCFAC86CA2C785BD97198A8E0C823EAAB03B5E7,E6BBC3543758A7383E49E6FFE45FFCD859407B7C18B59E392F8880E681A38532,F806394A7181E7279583E7B4513633F92665372B3241C1382483317CFF35F409,777019E5B29BF7AE9B20D3202C556FA51122FC5F0F0AD6F233BF0B278AE8D6C6,DDC61BA41251A914E627026A0F62E4E9ADEB6C8996ABDE0CD6D73C1A755C0697,85F256E2754B69B5286F1F1D8CAA5DB0F95ECCDE359F8F413B000C75C478A439,B27B227B81F5259913E8F2102FE4F5CEC05017C493AB88CD5D256498212E253B,407992B62615EFB3942A6FDB0F544D3D5853B0EEE651C5A21BE807828FA99915,4F528831AC0813FD668980AF2BF7D8E5520400DF27F391265EA4217677BEAEE0,C5F72A1483B7D05387F0EDEA3CF9B872E80A08188177AEA366A83B39F77E0878,57C4C545270DE5679E85609EC6055B6EEDF369DD2E1B80F325AF390F46B8C692,7DF4BDEE9359B559AF6D4C5BD65EAA8C5DED205306ECFEF5AD600316D03A2A0D,EEA292D62D7718152275145C3C51FDC28EA16BC3569BEF68631EF649FC7BEF1B,97E9369391B94887B69431716A20299DB988D3DE3C63AF3B0AF3166506B69E66,CA66321D54F7FA2ADE1CA197DE0D831F9B7FB89A447041AF028309465802DBA7'.Split(','); $tmp=Join-Path $env:AZL_INSTALL 'part.bin'; $output=[IO.File]::Create((Join-Path $env:AZL_INSTALL 'engine.zip')); try { for($i=0;$i -lt $checks.Count;$i++){ $id=($i+1).ToString('000'); Write-Host ('Downloading part '+$id+' of '+$checks.Count); $url=$env:AZL_URL+'/AzLRoute-Engine-1.1.0-windows-x64.zip.'+$id; $valid=$false; for($attempt=1;$attempt -le 4;$attempt++){ & (Join-Path $env:SystemRoot 'System32\curl.exe') --proto '=https' --proto-redir '=https' -fsSL --connect-timeout 30 --speed-limit 1024 --speed-time 90 $url -o $tmp; if($LASTEXITCODE -eq 0 -and (Get-FileHash -LiteralPath $tmp -Algorithm SHA256).Hash -eq $checks[$i]){$valid=$true; break}; Start-Sleep -Seconds 3 }; if(-not $valid){throw ('Part failed verification: '+$id)}; $inputFile=[IO.File]::OpenRead($tmp); try{$inputFile.CopyTo($output)}finally{$inputFile.Dispose()} } } finally{$output.Dispose()}" || goto fail
echo [3/3] Verifying SHA-256 and unpacking. Leave CMD open.
"%AZL_INSTALL%\azlway.exe" --install "%AZL_INSTALL%\engine.zip" || goto fail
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
