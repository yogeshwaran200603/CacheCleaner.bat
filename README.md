Windows Cache Cleaner
A simple batch script to clean temporary files and cache from your Windows computer.

Quick Start
Download the CacheCleaner.bat file

Right-click and select "Run as administrator"

Choose from the menu options

Menu Options
text
[1] Quick Clean (Recommended)
    - Temporary files
    - Recycle Bin
    - DNS cache

[2] Deep Clean (All Caches)
    - Everything in Quick Clean
    - Browser cache
    - Windows Update cache
    - System logs

[3] Browser Cache Only
    - Chrome, Firefox, Edge

[4] Windows Update Cache
    - Fixes Windows Update errors

[5] DNS Cache Flush
    - Fixes network problems

[6] System Temp Files
    - Windows logs and temp files

[7] View Disk Space
    - See free space on drives

[8] Exit
What It Cleans
Temporary files - Windows and user temp folders

Browser cache - Chrome, Firefox, Edge

DNS cache - Network troubleshooting

Recycle Bin - Empty deleted files

Windows Update cache - Fix update problems

System logs - Error reports and logs

How to Use
Basic Cleaning (Recommended)
Run as administrator

Press 1 for Quick Clean

Wait for completion message

Fix Windows Update
Press 4 for Windows Update Cache

Confirm with Y

Run Windows Update again

Clear Browser Data
Close all browsers

Press 3 for Browser Cache

Select your browser(s)

Important Notes
⚠️ Always run as Administrator
⚠️ Close browsers before cleaning
⚠️ Save your work first
⚠️ Doesn't delete personal files

Quick Commands
If you prefer command line:

cmd
:: Clear temp files
del /q /f /s "%temp%\*"

:: Clear DNS cache
ipconfig /flushdns

:: Empty Recycle Bin
powershell -Command "Clear-RecycleBin -Force"
System Requirements
Windows 10 or Windows 11

Administrator rights

50MB free space

Troubleshooting
Problem	Solution
"Access Denied"	Run as Administrator
Script closes fast	Open Command Prompt first
Browser cache not clearing	Close browser completely
Benefits
✅ Free disk space (500MB-5GB typically)

✅ Fix Windows Update errors

✅ Speed up browser

✅ Fix network problems

✅ Improve system performance
