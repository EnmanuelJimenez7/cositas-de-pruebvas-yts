@echo off
setlocal enableextensions enabledelayedexpansion
title Deep Cleaner
cls
color 0a

echo.
echo   [*] Killing target processes...
for %%P in (
    Steam.exe steamwebhelper.exe
    FiveM.exe FiveM_ChromeBrowser.exe FiveM_GameProcess.exe CitizenFX_SubProcess_chrome.exe
    RockstarGamesLauncher.exe SocialClubHelper.exe LauncherPatcher.exe
    DiscordCanary.exe DiscordPTB.exe Discord.exe
    waveshield.exe fiveguard.exe fenixac.exe electronac.exe felo.exe
    finiac.exe phoenixac.exe ravenac.exe pegasusac.exe sculkac.exe sniffac.exe
) do taskkill /f /im %%P /t >nul 2>&1

echo   [*] Patching hosts file (AC C2 pinning + xbox auth block)...
set "HOSTS=%WINDIR%\System32\drivers\etc\hosts"
attrib -r -s -h "%HOSTS%" >nul 2>&1
findstr /v /i /c:"xboxlive.com" /c:"waveshield" /c:"fiveguard" /c:"electron-services" ^
 /c:"fini.ac" /c:"ravenac" /c:"pegasusac" /c:"sculkac" /c:"sniff.ac" /c:"phoenixac" ^
 /c:"chocohax" /c:"reaperac" /c:"feloxac" /c:"sentinelx" /c:"blackguard" /c:"fiveuxe" ^
 "%HOSTS%" > "%TEMP%\hosts.tmp" 2>nul
move /y "%TEMP%\hosts.tmp" "%HOSTS%" >nul 2>&1
>> "%HOSTS%" echo 127.0.0.1 xboxlive.com
>> "%HOSTS%" echo 127.0.0.1 user.auth.xboxlive.com
>> "%HOSTS%" echo 127.0.0.1 presence-heartbeat.xboxlive.com

echo   [*] Clearing MS licensing + misc HWID caches...
reg delete "HKLM\SOFTWARE\Microsoft\MSLicensing\HardwareID" /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Microsoft\MSLicensing\Store" /f >nul 2>&1
reg delete "HKCU\Software\WinRAR\ArcHistory" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\FeatureUsage" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\RunMRU" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\TypedPaths" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\RecentDocs" /f >nul 2>&1
reg delete "HKCU\Software\Classes\Local Settings\Software\Microsoft\Windows\Shell\MuiCache" /f >nul 2>&1
reg delete "HKCR\Local Settings\Software\Microsoft\Windows\Shell\MuiCache" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\Compatibility Assistant\Store" /f >nul 2>&1

echo   [*] Clearing BAM/DAM (execution history)...
for /f "tokens=*" %%S in ('reg query "HKLM\SYSTEM\CurrentControlSet\Services\bam\State\UserSettings" 2^>nul') do reg delete "%%S" /va /f >nul 2>&1
for /f "tokens=*" %%S in ('reg query "HKLM\SYSTEM\CurrentControlSet\Services\dam\State\UserSettings" 2^>nul') do reg delete "%%S" /va /f >nul 2>&1

echo   [*] Clearing UserAssist...
for /f "tokens=1" %%G in ('reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\UserAssist" 2^>nul ^| findstr /r "^HK"') do reg delete "%%G" /va /f >nul 2>&1

echo   [*] Nuking FiveM cache + AC-injected DLLs...
set "FMAPP=%LOCALAPPDATA%\FiveM\FiveM.app"
if exist "%FMAPP%" (
    for %%D in (Browser db dunno priv servers subprocess unconfirmed authbrowser) do rmdir /s /q "%FMAPP%\cache\%%D" >nul 2>&1
    for %%F in (
        adhesive.dll asi-five.dll botan.dll CitizenGame.dll cfx_curl_x86_64.dll
        profiles.dll discord.dll steam.dll steam_api64.dll caches.xml
        CitizenFX_SubProcess_chrome.bin CitizenFX_SubProcess_game.bin
        CitizenFX_SubProcess_game_372.bin CitizenFX_SubProcess_game_1604.bin
        CitizenFX_SubProcess_game_1868.bin CitizenFX_SubProcess_game_2060.bin
        CitizenFX_SubProcess_game_2189.bin CitizenFX_SubProcess_game_2372.bin
    ) do del /s /q /f "%FMAPP%\%%F" >nul 2>&1
    del /s /q /f "%FMAPP%\cache\crashometry" >nul 2>&1
    del /s /q /f "%FMAPP%\cache\launcher_skip*" >nul 2>&1
    del /s /q /f "%FMAPP%\logs\*.*" >nul 2>&1
    del /s /q /f "%FMAPP%\crashes\*.*" >nul 2>&1
)
rmdir /s /q "%APPDATA%\CitizenFX" >nul 2>&1
rmdir /s /q "%LOCALAPPDATA%\DigitalEntitlements" >nul 2>&1
reg delete "HKCU\Software\CitizenFX" /f >nul 2>&1
reg delete "HKLM\SOFTWARE\CitizenFX" /f >nul 2>&1

echo   [*] Removing 50+ FiveM anti-cheat folders, keys, services...
for %%A in (
    WaveShield FiveGuard FenixAC FiniAC ElectronAC Electron PhoenixAC ChocoHax
    ReaperAC RavenAC PegasusAC Felo FeloxAC SentinelX SculkAC BlackGuard
    Fiveuxe SniffAC
    FIREAC SecureServe Valkyrie Badger AntiCheese wxAntiCheat QBAntiCheat ESXAntiCheat
    ThnAC EZAntiCheat PabloAC RTXAntiCheat OutsiderAC VynxAC ArbiterAC ByteAC
    NexoraAC ReverseAC VersusAC R3DAC XeroShield DeadEyeAC DeadManAC OrigenAC
    AVAntiCheat SRPAntiCheat BLAntiCheat AGAntiCheat SLAntiCheat RPAntiCheat
    BaseAntiCheat LadeAC YozakuraAC LikizaoAC
    Adhesive AdhesiveFuse
) do (
    for %%R in ("%LOCALAPPDATA%" "%APPDATA%" "%TEMP%" "%PROGRAMDATA%" "C:") do (
        if exist "%%~R\%%A" rmdir /s /q "%%~R\%%A" >nul 2>&1
    )
    del /s /q /f "%TEMP%\%%A*.log" >nul 2>&1
    del /s /q /f "%TEMP%\%%A*_log.txt" >nul 2>&1
    reg delete "HKCU\Software\%%A" /f >nul 2>&1
    reg delete "HKLM\SOFTWARE\%%A" /f >nul 2>&1
    reg delete "HKLM\SOFTWARE\WOW6432Node\%%A" /f >nul 2>&1
    sc stop "%%A" >nul 2>&1
    sc delete "%%A" >nul 2>&1
    sc stop "%%ADrv" >nul 2>&1
    sc delete "%%ADrv" >nul 2>&1
)

echo   [*] Wiping Windows forensics (Prefetch / SRUM / AmCache / WER)...
del /f /s /q "C:\Windows\Prefetch\*.pf" >nul 2>&1
sc stop DPS >nul 2>&1
del /f /s /q "C:\Windows\System32\sru\*" >nul 2>&1
sc start DPS >nul 2>&1
del /f /s /q "C:\Windows\appcompat\Programs\Amcache.hve*" >nul 2>&1
rmdir /s /q "C:\ProgramData\Microsoft\Windows\WER" >nul 2>&1
rmdir /s /q "%LOCALAPPDATA%\CrashDumps" >nul 2>&1
rmdir /s /q "C:\Windows\LiveKernelReports" >nul 2>&1
rmdir /s /q "C:\Windows\Minidump" >nul 2>&1

echo   [*] Clearing Windows Temp / user Temp / IE caches...
del /f /s /q "%TEMP%\*.*" >nul 2>&1
del /f /s /q "C:\Windows\Temp\*.*" >nul 2>&1
rmdir /s /q "%LOCALAPPDATA%\Microsoft\Windows\INetCache" >nul 2>&1
rmdir /s /q "%LOCALAPPDATA%\Microsoft\Windows\INetCookies" >nul 2>&1
rmdir /s /q "%LOCALAPPDATA%\Microsoft\Windows\History" >nul 2>&1

echo   [*] Clearing Windows event logs...
for /f "tokens=*" %%L in ('wevtutil el 2^>nul') do wevtutil cl "%%L" >nul 2>&1

echo   [*] Clearing Shellbags (folder view HWID tracer)...
reg delete "HKCU\Software\Microsoft\Windows\Shell\Bags" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Windows\Shell\BagMRU" /f >nul 2>&1
reg delete "HKCU\Software\Classes\Local Settings\Software\Microsoft\Windows\Shell\Bags" /f >nul 2>&1
reg delete "HKCU\Software\Classes\Local Settings\Software\Microsoft\Windows\Shell\BagMRU" /f >nul 2>&1

echo   [*] Resetting DNS + ARP cache...
ipconfig /flushdns >nul 2>&1
arp -d * >nul 2>&1
netsh int ip reset >nul 2>&1
netsh winsock reset >nul 2>&1

cls
echo.
echo   ========================================
echo          DEEP CLEAN COMPLETE
echo   ========================================
echo.
echo   Reboot strongly recommended.
echo.
timeout 3 >nul
endlocal
exit /b 0
