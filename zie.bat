@echo off
cd /d "C:\Users\rose\AppData\Local\Potassium\workspace\VulnDump"
git add -A
git commit -m "dump %date% %time%"
git push