# quickDVD-A v1.3 (prerelease)

WARNING: This only works on Windows. DVDDecrypter and ImgBurn are both broken on Wine, so a cross-platform implementation is currently impossible due to those dependencies. I am working on a Python-based version with a simple GUI and cross-platform libraries, but ***do not expect it to be done anytime soon***

It is vital for you to read all instructions carefully before using the script to make sure nothing goes wrong.
Here is the link to the Github Repo in case you lose any components you might need.
https://github.com/xhydrochaeris/quickDVD-A

## Files:

Check that you have the following components:
- SetupDVDDecrypter_3.5.4.0.exe ([Download](https://www.videohelp.com/software/DVD-Decrypter))
- foobar2000_v2.25.9.exe ([Download (32-bit)](https://www.foobar2000.org/download))
- foo_input_dvda-0.8.2.zip ([Download](https://sourceforge.net/projects/dvdadecoder/))
- SetupImgBurn_2.5.8.0.exe ([Download](https://www.imgburn.com/index.php?act=download))

Run the three .exe files to install the programs. Say no when DVD Decrypter and ImgBurn ask to check for updates.

Extract foo_input_dvda-0.8.2.zip

Also, after installation, run Foobar2000, go to File/Preferences/Components/Install, select foo_input_dvda.fb2k-component from the extracted folder, and Apply changes.

## Paths:

Fill in the "paths.txt" file and put it in the same folder as the script. A sample file is included in this package.
- `dvd-drive-path: D:\` the drive path of your PC's DVD drive
- `rip-destination: W:\folder\` the path to the folder in which you want your ISO to appear. make sure you do not have a folder named "TEMP" already existing in that path!!
- `fb2k-path: C:\Program Files (x86)\foobar2000\foobar2000.exe` the path to the foobar2000 executable file
- `dvddecrypt-path: C:\Program Files (x86)\DVD Decrypter\DVDDecrypter.exe` the path to the DVD Decrypter executable file
- `imgburn-path: C:\Program Files (x86)\ImgBurn\ImgBurn.exe` the path to the ImgBurn executable file

## Ripping

Run Windows PowerShell (NOT Windows PowerShell ISE) from the Start Menu and paste the following code, and press enter:

`Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser`

Right-click the "quickDVD-A.ps1" script and Run with PowerShell. Follow all instructions as they are given by the program.
  - DO NOT close the script (unless you get an "Out of system resources" error in DVD Decrypter)
  - DO NOT close any programs opened by the script (i.e. foobar2000, imgburn, dvd decrypter)
  - DO NOT mess with any files/folders created by the script

Once ripping has finished, the TEMP folder will be deleted from your specified rip destination folder, and you will be left with an ISO file.

Test the ISO by playing it in VLC media player and in foobar2000. If both work, you have a perfect ISO rip of your DVD-A!

## Changelog
### v1.3-running
- DVD now ejected automatically at the end of ripping process

### v1.2
- Made paths.txt parsing more tolerant of missing "\" at the end of Rip destination folder path.
- Also made checks to ensure the DVD drive letter path is correct.
- Also now create "TEMP\AUDIO_TS\" in advance as newer versions of FB2K don't like it when the copy destination doesn't exist
- Fixed stupid "$HAS_VTS = True/False" blunder (True/False don't exist in powershell)
- Added partial execution detection to continue progress in case something goes wrong

### v1.1.1
- Changed README, updated component binaries

### v1.1
- now detects if your disc doesn't have a VIDEO_TS folder and avoids copying VIDEO_TS if it doesn't

## Special Thanks
Special thanks to billonius & voodooninjamunky
