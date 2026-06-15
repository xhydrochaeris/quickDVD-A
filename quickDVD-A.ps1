#quickDVD-A v1.1

$CHKRDME = "Check out the read me for important information you may have missed!"
$WNDWCLS = "This window will close in 15 seconds"

function Chk-Get {
    param (
        $LineNum, $StrLen
    )
    $curr = (Get-Content -Path ".\paths.txt")[$LineNum]
    if ($curr.Length -gt $StrLen){
       Return $curr.Substring($StrLen, $curr.Length - $StrLen)
    }
    else {
        Start-Sleep -Seconds 10
        Exit
    }
}

"-------------------------------"
"-quickDVD-A v1.1   2023.09.26 -"
"-------------------------------"
''
"Weclome to quickDVD-A!"
Write-Host "Checking paths.txt..." -ForegroundColor Yellow
if (Test-Path (".\paths.txt")){
    Write-Host "Paths.txt found!" -ForegroundColor Green
}
else {
    Write-Host ".\paths.txt does not exist!, did you run this script correctly?" -ForegroundColor Red
    Write-Host $CHKRDME  -ForegroundColor Red
    Write-Host $WNDWCLS  -ForegroundColor Red
    Start-Sleep -Seconds 15
    Exit
}
Write-Host "Grabbing content..." -ForegroundColor Yellow
"If this window closes, something is wrong with your paths.txt file"
$DVDDRIVE = Chk-Get -LineNum 0 -StrLen 16
$RIPDEST = Chk-Get -LineNum 1 -StrLen 17
$FB2KPATH = Chk-Get -LineNum 2 -StrLen 11
$DVDDECR = Chk-Get -LineNum 3 -StrLen 17
$IMGBURNPATH = Chk-Get -LineNum 4 -StrLen 14
Write-Host "Success!" -ForegroundColor Green

$RIPTEMP = $RIPDEST + "TEMP\"
$VOLUMELABEL = (Get-Volume -FilePath $DVDDRIVE).FileSystemLabel

Write-Host "Confirm ripper settings:" -ForegroundColor Yellow
"DVD drive path:         " + $DVDDRIVE
"Rip destination folder: " + $RIPDEST
"Foobar2000 exe path:    " + $FB2KPATH
"DVD Decrypter exe path: " + $DVDDECR
"ImgBurn exe path:       " + $IMGBURNPATH
''
'If all of the above information is correct, type "Y" and hit enter. If it is incorrect, hit enter without typing anything and the script will close.'
$ans = Read-Host -Prompt ">"
if ((-not ($ans -eq "y")) -and (-not ($ans -eq "Y"))) {
    Exit
}
Write-Host "Rip settings confirmed!" -ForegroundColor Green

#1/3 start foobar and copy DVD-A
""
Write-Host "Part 1/3" -BackgroundColor Magenta
"This is the only non-automatable part of the quickDVD-A ripping process. You have to do this part yourself."
''
"foobar2000 will start and load a track from the DVD-A. Right click the track."
'From the context menu, select File Operations -> Copy to...'
Set-Clipboard -Value ($RIPTEMP + "AUDIO_TS\")
'In the "Destination folder" field, paste the path that was just copied to your clipboard.'
'Be sure that "Copy entire source folder content" is checked, then hit "Run"'
'Close foobar2000 after copying is done!'
''
Read-Host -Prompt 'Hit Enter to begin this part.'
foreach ($objFile in Get-ChildItem ($DVDDRIVE + "AUDIO_TS\")) {
    if ($objFile.Name.Substring($objFile.Name.Length - 4, 4) -eq ".AOB") {
    $fOpen = $objFile.Name
    Break
    }
}
Write-Host "Waiting for foobar2000 to terminate..." -ForegroundColor Yellow
Start-Process -FilePath $FB2KPATH -ArgumentList ($DVDDRIVE + "AUDIO_TS\" + $fOpen) -Wait
''
#2/2 start DVDdecrypter and copy VTS
Write-Host "Part 2/3" -BackgroundColor Magenta
Write-Host "Checking if VIDEO_TS exists..." -ForegroundColor Yellow
if (Test-Path ($DVDDRIVE + "VIDEO_TS\")){
    $HASVTS = True
    Write-Host "VIDEO_TS found!" -ForegroundColor Green
    "This part will rip the DVD video portion."
    "Note that DVD-Decrypter may throw a few errors after ripping is done. Just hit OK on them until it closes."
    Read-Host -Prompt "Hit enter to start DVD Decrypter."
    New-Item -Path ($RIPTEMP + "VIDEO_TS") -ItemType Directory
    Write-Host "Waiting for DVD Decrypter to terminate..." -ForegroundColor Yellow
    Start-Process -FilePath $DVDDECR -ArgumentList ('/mode file /src "' + $DVDDRIVE + '" /dest "' + $RIPTEMP + 'VIDEO_TS\" /start /close') -Wait
}
else{
    $HASVTS = False
    Write-Host "Disc has no VIDEO_TS folder" -ForegroundColor Yellow
}


""
Write-Host "Part 3/3" -BackgroundColor Magenta
#3/3 re-tag files and build iso with imgburn
foreach ($objFile in Get-ChildItem ($DVDDRIVE + "AUDIO_TS\")) {
    if (Test-Path ($RIPTEMP + "AUDIO_TS\" + $objFile.Name)){
        (Get-Item ($RIPTEMP + "AUDIO_TS\" + $objFile.Name)).CreationTime=($objFile.CreationTime)
        (Get-Item ($RIPTEMP + "AUDIO_TS\" + $objFile.Name)).LastWriteTime=($objFile.LastWriteTime)
        (Get-Item ($RIPTEMP + "AUDIO_TS\" + $objFile.Name)).LastAccessTime=($objFile.LastAccessTime)
    }
}
if ($HASVTS){
    foreach ($objFile in Get-ChildItem ($DVDDRIVE + "VIDEO_TS\")) {
        if (Test-Path ($RIPTEMP + "VIDEO_TS\" + $objFile.Name)){
            (Get-Item ($RIPTEMP + "VIDEO_TS\" + $objFile.Name)).CreationTime=($objFile.CreationTime)
            (Get-Item ($RIPTEMP + "VIDEO_TS\" + $objFile.Name)).LastWriteTime=($objFile.LastWriteTime)
            (Get-Item ($RIPTEMP + "VIDEO_TS\" + $objFile.Name)).LastAccessTime=($objFile.LastAccessTime)
        }
    }
}

Read-Host -Prompt "Hit enter to start ImgBurn. You just need to click OK on a single dialog box to start."
Write-Host "Waiting for ImgBurn to terminate..." -ForegroundColor Yellow
Start-Process -FilePath $IMGBURNPATH -ArgumentList ('/mode build /src "' + $RIPTEMP + '" /dest "' + $RIPDEST + $VOLUMELABEL + '.iso" /filesystem "ISO9660 + UDF" /udfrevision "1.02" /volumelabel "' + $VOLUMELABEL + '" /start /close') -Wait

Remove-Item -Path $RIPTEMP -Recurse
Remove-Item -Path ($RIPDEST + $VOLUMELABEL + '.mds')
Write-Host "Rip Successfully Completed!!!" -ForegroundColor Green
Invoke-Item $RIPDEST
Start-Sleep -Seconds 10

#trans rights