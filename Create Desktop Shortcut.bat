@echo off
title BlockBunker shortcut
cd /d "%~dp0"
rem Puts a "BlockBunker" shortcut with the BlockBunker logo on your desktop.
rem Keep this file, blockbunker.ico and BlockBunker_Vault_Shareable.html together in one folder.
if not exist "%~dp0BlockBunker_Vault_Shareable.html" (
  echo BlockBunker_Vault_Shareable.html is not in this folder. Put it next to this file and run again.
  pause
  exit /b 1
)
powershell -NoProfile -ExecutionPolicy Bypass -Command "$d=[Environment]::GetFolderPath('Desktop'); $s=(New-Object -ComObject WScript.Shell).CreateShortcut($d+'\BlockBunker.lnk'); $s.TargetPath='%~dp0BlockBunker_Vault_Shareable.html'; $s.WorkingDirectory='%~dp0'; $s.IconLocation='%~dp0blockbunker.ico,0'; $s.Description='BlockBunker: encrypted crypto wallet vault'; $s.Save()"
if errorlevel 1 (
  echo Could not create the shortcut.
) else (
  echo Done. A "BlockBunker" shortcut with its logo is on your desktop.
)
pause
