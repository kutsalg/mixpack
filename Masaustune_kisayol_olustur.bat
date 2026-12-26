@echo off
chcp 65001 >nul
powershell -NoProfile -Command "$ws=New-Object -ComObject WScript.Shell; $p=[Environment]::GetFolderPath('Desktop')+'\MixPack.lnk'; $s=$ws.CreateShortcut($p); $s.TargetPath='%~dp0MixPack.exe'; $s.WorkingDirectory='%~dp0'; $s.IconLocation='%~dp0MixPack.exe,0'; $s.Save()"
if errorlevel 1 (echo Kisayol olusturulamadi. MixPack.exe dosyasina sag tiklayip "Gonder - Masaustu (kisayol olustur)" secin.) else (echo Masaustune MixPack kisayolu olusturuldu.)
pause
