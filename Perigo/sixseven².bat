@echo off
title 67²

powershell -ExecutionPolicy Bypass -Command ^
"$obj = New-Object -ComObject WScript.Shell; ^
for($i=0; $i -lt 50; $i++){$obj.SendKeys([char]175)}"

start "" "C:\Program Files\Google\Chrome\Application\chrome.exe" ^
    "https://www.youtube.com/@HowToBasic" ^
    "https://www.youtube.com/results?search_query=howtobasic" ^
    "https://www.google.com/search?tbm=isch&q=gassy+bowser" ^
    "https://www.google.com/search?tbm=isch&q=incredible+gassy" ^
    "https://www.google.com/search?tbm=isch&q=trump+chair+meme"


start "" "C:\Program Files\Mozilla Firefox\firefox.exe" ^
    "https://www.youtube.com/@HowToBasic" ^
    "https://www.youtube.com/results?search_query=howtobasic" ^
    "https://www.google.com/search?tbm=isch&q=gassy+bowser" ^
    "https://www.google.com/search?tbm=isch&q=incredible+gassy" ^
    "https://www.google.com/search?tbm=isch&q=trump+chair+meme"

powershell -NoProfile -Command ^
    "$ps = [PowerShell]::Create();" ^
    "Rundll32.exe user32.dll,UpdatePerUserSystemParameters 1, True;" ^
    "Write-Host 'Configuracoes aplicadas! Se nao mudar, tente reiniciar o Explorer.'"

reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\DefaultNetworkConfiguration\Cloud\default$windows.data.bluelightreduction.settings" /v "Data" /t REG_BINARY /d 02000000000000000000000000000000 /f >nul 2>&1s

taskkill /f /im explorer.exe & start explorer.exe
timeout /t 2 /nobreak >nul
exit