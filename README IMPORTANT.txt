-READ ME, ALL OF ME!-------------------------
-quickDVD-A v1.1                            -
-sloppyright 2023 by xhydrochaeris          -
-special thanks to jiggy & voodooninjamunky -
---------------------------------------------

It is vital for you to read all instructions carefully before using the script to make sure nothing goes wrong.
Here is the link to the Mega folder in case you lose any components you might need.
https://mega.nz/folder/wF8WzT7b#d2QFDhDbO43GVXFPoer0_w

1. Make sure the script matches the hashes specified: Do not run untrusted PowerShell scripts!!!
	quickDVD-A.ps1			CRC32 881bb0e4	MD5 04d2a13c9e0bcd9f1f7bddb46d520ff2

2. Make sure you the following programs are installed and working
  > foobar2000 (32 bit) AND its DVD-A component
	foobar2000_v2.0.exe		CRC32 acd5a603	MD5 b97585a326bbd8785afc2ee664eff73f
	foo_input_dvda-0.6.3.zip	CRC32 e5cefaec	MD5 448ed725011632b4a2c698920b069973
  > DVD Decrypter
	SetupDVDDecrypter_3.5.4.0.exe	CRC32 4a27d636	MD5 78d806097da8e8b8d595827cccddf6d9
  > ImgBurn
	SetupImgBurn_2.5.8.0.exe	CRC32 1af3cd36	MD5 4bf2b8f4b46385bfda4d65e423cfb868
Useful links:
Download foobar2000: https://www.foobar2000.org/download
Download foobar2000 DVD-A component: https://sourceforge.net/projects/dvdadecoder/
Download DVD Decrypter: https://www.videohelp.com/software/DVD-Decrypter
Download ImgBurn: https://www.imgburn.com/index.php?act=download
Or you can just use the files in the "components" folder

3. Fill in the "paths.txt" file and put it in the same folder as the script. A sample file is included in this package.
  dvd-drive-path: D:\
  > the drive path of your PC's DVD drive

  rip-destination: W:\folder\
  > the path to the folder in which you want your ISO to appear. make sure you do not have a folder named "temp" already existing in that path!!

  fb2k-path: C:\Program Files (x86)\foobar2000\foobar2000.exe
  > the path to the foobar2000 executable file

  dvddecrypt-path: C:\Program Files (x86)\DVD Decrypter\DVDDecrypter.exe
  > the path to the DVD Decrypter executable file

  imgburn-path: C:\Program Files (x86)\ImgBurn\ImgBurn.exe
  > the path to the ImgBurn executable file

4. Run Windows PowerShell (NOT Windows PowerShell ISE) from the Start Menu and paste the following code, and press enter:
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser

5. Right-click the "quickDVD-A.ps1" script and Run with PowerShell. Follow all instructions as they are given by the program.
  DO NOT:
  > close the script
  > close any programs opened by the script (i.e. foobar2000, imgburn, dvd decrypter)
  > mess with any files/folders created by the script

6. Once ripping has finished, the TEMP folder will be deleted from your specified rip destination folder, and you will be left with an ISO file.

7. Test the ISO by playing it in VLC media player and in foobar2000. If both work, you have a perfect ISO rip of your DVD-A!

-CHANGELOG-----
v1.1 now detects if your disc doesn't have a VIDEO_TS folder and avoids copying VIDEO_TS if it doesn't

-POSSIBLY UPCOMING FEATURES FOR FUTURE VERSIONS-----
v1.0 is very simple and just barely does the job. However, future versions will likely expand the functionality of the script. Possible future enhancemens include:
> progress checking in order to continue the ripping process in case of an accident
> (not likely) automated ripping with foobar2000
> optional spek generation
> optional DR checking
> optional conversion to flac

These additions will only come when I feel like it, or if someone else makes a modification to my script, so don't expect them anytime soon.