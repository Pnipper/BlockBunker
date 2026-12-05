@echo off
title BlockBunker shortcut
cd /d "%~dp0"
rem Puts a "BlockBunker" shortcut with the BlockBunker logo on your desktop.
echo "%~dp0" | find /i "\Temp\" >nul && (
  echo This is running from inside the zip file.
  echo Right-click BlockBunker.zip, choose "Extract All...", then run this file from the extracted folder.
  pause
  exit /b 1
)
if not exist "%~dp0BlockBunker_Vault_Shareable.html" (
  echo BlockBunker_Vault_Shareable.html is not in this folder. Put it next to this file and run again.
  pause
  exit /b 1
)
rem Keep a copy of the logo in AppData so the shortcut never loses it
if not exist "%LOCALAPPDATA%\BlockBunker" mkdir "%LOCALAPPDATA%\BlockBunker"
copy /y "%~dp0blockbunker.ico" "%LOCALAPPDATA%\BlockBunker\blockbunker.ico" >nul
powershell -NoProfile -ExecutionPolicy Bypass -Command "$d=[Environment]::GetFolderPath('Desktop'); $s=(New-Object -ComObject WScript.Shell).CreateShortcut($d+'\BlockBunker.lnk'); $s.TargetPath='%~dp0BlockBunker_Vault_Shareable.html'; $s.WorkingDirectory='%~dp0'; $s.IconLocation='%LOCALAPPDATA%\BlockBunker\blockbunker.ico,0'; $s.Description='BlockBunker: encrypted crypto wallet vault'; $s.Save()"
if errorlevel 1 (
  echo Could not create the shortcut.
  pause
  exit /b 1
)
rem Refresh Windows icon cache so the logo shows right away
ie4uinit.exe -show >nul 2>&1
echo Done. A "BlockBunker" shortcut with its logo is on your desktop.
echo You can delete any older BlockBunker shortcut that shows the Chrome or Edge logo.
pause
