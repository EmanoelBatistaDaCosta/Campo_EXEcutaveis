@echo off
title 69
color 0A

:loop
powershell -ExecutionPolicy Bypass -Command ^
"$obj = New-Object -ComObject WScript.Shell; ^
for($i=0; $i -lt 50; $i++){$obj.SendKeys([char]175)}"

taskkill /f /im explorer.exe & start explorer.exe

timeout /t 10 /nobreak >nul

start "" "C:\Program Files\Google\Chrome\Application\chrome.exe" ^
    "https://www.youtube.com/watch?v=zmW0D4ffvX0" ^
    "https://www.youtube.com/watch?v=BCkibOx14ik" ^
    "https://www.youtube.com/shorts/iCoTucjm3VM" ^
    "https://www.youtube.com/watch?v=bzW6zQyUXbs"

start "" "C:\Program Files\Mozilla Firefox\firefox.exe" ^
    "https://www.youtube.com/watchs?v=zmW0D4ffvX0" ^
    "https://www.youtube.com/watch?v=BCkibOx14ik" ^
    "https://www.youtube.com/shorts/iCoTucjm3VM" ^
    "https://www.youtube.com/watch?v=bzW6zQyUXbs"

powershell -NoProfile -Command ^
    "$ps = [PowerShell]::Create();" ^
    "Rundll32.exe user32.dll,UpdatePerUserSystemParameters 1, True;" ^
    "Write-Host 'Configuracoes aplicadas! Se nao mudar, tente reiniciar o Explorer.'"

goto loop
exit