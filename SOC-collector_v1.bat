@echo off
cls
title 取证信息采集脚本
echo=
echo ********************************
echo manjuu安全部门快速取证
echo ********************************

:menu
echo 1.快速模式
echo 2.完整模式
echo Q.取消

:choosemode
set /p mode=请选择采集模式：
if /i %mode%==1 (
	goto quickmode
)^
else if /i %mode%==2 (
	goto fullmode
)^
else if /i %mode%==Q (
	goto endd
)^
else (
	echo 选择无效，请重新输入！
	goto choosemode
)

:quickmode
cls
echo 进行快速采集……

::取IP地址

for /f "tokens=4 delims= " %%i in ('route print ^| find " 0.0.0.0" ^| findstr /r /c:" 10.*$"') do (set ipaddr=%%i)
set ipaddr=%ipaddr%

if "%ipaddr%"=="" (
	set ipaddr=NULL
)

::采集
set dirname=D:\ManjuuIR-Collector-%ipaddr%-quick
d: & md %dirname% & cd %dirname%

md Windows_logs
md Prefetch
md Recent

copy /Y "C:\Windows\System32\winevt\Logs\Application.evtx" .\Windows_logs\
copy /Y "C:\Windows\System32\winevt\Logs\Security.evtx" .\Windows_logs\
copy /Y "C:\Windows\System32\winevt\Logs\System.evtx" .\Windows_logs\
copy /Y "C:\Windows\System32\Winevt\Logs\Setup.evtx" .\Windows_logs\
copy /Y "C:\Windows\System32\winevt\Logs\Windows PowerShell.evtx" .\Windows_logs\
copy /Y "C:\Windows\System32\winevt\Logs\Microsoft-Windows-TerminalServices-RemoteConnectionManager%%4Operational.evtx" .\Windows_logs\
copy /Y "C:\Windows\System32\Winevt\Logs\Microsoft-Windows-Sysmon%%4Operational.evtx" .\Windows_logs\

copy /Y "C:\Users\%username%\AppData\Local\Google\Chrome\User Data\Default\History" .\Chrome_History

copy /Y C:\Users\%username%\AppData\Roaming\Microsoft\Windows\Recent .\Recent
copy /Y C:\Windows\Prefetch .\Prefetch


reg export "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\AppCompatCache" shimcache.reg 
reg export "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\UserAssist" UserAssit.reg 
reg export "HKLM\Software\Microsoft\Windows NT\CurrentVersion\Image File Execution Options" IFEO.reg  
reg export "HKLM\Software\Microsoft\Windows\CurrentVersion\Run" CurrentVersionRun.reg  
reg export "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Browser Helper Objects" BHO.reg
reg export "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\ShellExecuteHooks" ShellExecuteHooks.reg
reg export "HKLM\SYSTEM\CurrentControlSet\Services" CurrentControlSet_Services.reg
reg export "HKLM\SYSTEM\ControlSet001\Services"  ControlSet001_Services.reg
reg export "HKLM\SYSTEM\ControlSet002\Services"  ControlSet002_Services.reg
::for XP 2000 2003
reg export  "HKCU\Software\Microsoft\Windows\ShellNoRoam\MUICache" MuiCache.reg 
::for vista 7 8 8.1 10
reg export  "HKCU\Software\Classes\Local Settings\Software\Microsoft\Windows\Shell\MuiCache" MuiCache.reg 
::win10 only
reg export  "HKLM\SYSTEM\CurrentControlSet\Services\bam\UserSettings" UserSettings.reg  

ipconfig /all >> ip.txt
systeminfo >> info.txt
wmic qfe list >> installed_KB.txt
wmic product list full /format:hform >> product.html
tasklist /V /FO CSV >> tasklist_process.csv
tasklist /SVC /FO CSV >> tasklist_services.csv
netstat -abon >> netstat.txt
netstat -aon | FIND "ESTABLISHED" >> netstat_ESTABLISHED.txt
set >> enviromment_var.txt
net user >> net_user.txt
net use >> net_use.txt
net session >> net_session.txt
nbtstat -S >> nbtstat.txt
dir C:\Windows\System32\ /A:H >> dir_system32_hide.txt
net localgroup >> net_localgroup.txt
net localgroup administrators >> net_localgroup_admin.txt
wmic startup list full /format:hform >> startup.html
ipconfig /displaydns >> dns_cache.txt
schtasks /query /FO LIST /V >> schtask.txt
wmic process list full /format:hform >> process.html
wmic service list full /format:hform >> services.html
wmic job list full /format:hform >> job.html

goto endd

:fullmode
cls
echo 进行完整采集，请耐心等待……

::取IP地址

for /f "tokens=4 delims= " %%i in ('route print ^| find " 0.0.0.0" ^| findstr /r /c:" 10.*$"') do (set ipaddr=%%i)
set ipaddr=%ipaddr%

if "%ipaddr%"=="" (
	set ipaddr=NULL
)

::采集
set dirname=D:\ManjuuIR-Collector-%ipaddr%-full
d: & md %dirname% & cd %dirname%
md Windows_logs
md Prefetch
md Recent

::md BSOD_DUMP
copy /Y C:\Windows\System32\winevt\Logs .\Windows_logs\
copy /Y C:\Windows\Prefetch .\Prefetch
copy /Y C:\Windows\AppCompat\Programs\Amcache.hve .\
copy /Y C:\Users\%username%\AppData\Roaming\Microsoft\Windows\Recent .\Recent
copy /Y "C:\Users\%username%\AppData\Local\Google\Chrome\User Data\Default\History" .\Chrome_History



::copy /Y C:\Windows\MEMORY.DMP .\BSOD_DUMP\
::copy /Y C:\Windows\Minidump .\BSOD_DUMP\
reg export "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\AppCompatCache" shimcache.reg 
reg export "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\UserAssist" UserAssit.reg 
reg export "HKLM\Software\Microsoft\Windows NT\CurrentVersion\Image File Execution Options" IFEO.reg  
reg export "HKLM\Software\Microsoft\Windows\CurrentVersion\Run" CurrentVersionRun.reg  
reg export "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Browser Helper Objects" BHO.reg
reg export "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\ShellExecuteHooks" ShellExecuteHooks.reg
reg export "HKLM\SYSTEM\CurrentControlSet\Services" CurrentControlSet_Services.reg
reg export "HKLM\SYSTEM\ControlSet001\Services"  ControlSet001_Services.reg
reg export "HKLM\SYSTEM\ControlSet002\Services"  ControlSet002_Services.reg
::for XP 2000 2003
reg export  "HKCU\Software\Microsoft\Windows\ShellNoRoam\MUICache" MuiCache.reg 
::for vista 7 8 8.1 10
reg export  "HKCU\Software\Classes\Local Settings\Software\Microsoft\Windows\Shell\MuiCache" MuiCache.reg 
::win10 only
reg export  "HKLM\SYSTEM\CurrentControlSet\Services\bam\UserSettings" UserSettings.reg   

ipconfig /all  >>ip.txt
systeminfo  >> info.txt
wmic qfe list >>installed_KB.txt
wmic /output:InstalledSoftwareList.txt product get name,version
tasklist /V /FO CSV >> tasklist_process.csv
tasklist /SVC /FO CSV >> tasklist_services.csv
netstat -abon >> netstat.txt
netstat -aon | FIND "ESTABLISHED" >> netstat_ESTABLISHED.txt
set >> enviromment_var.txt
net share >> net_share.txt 
net user >> net_user.txt
net use >> net_use.txt
net session >> net_session.txt
nbtstat -S >> nbtstat.txt
net view >> net_view.txt
dir C:\Windows\System32\ /A:H >> dir_system32_hide.txt
net localgroup >> net_localgroup.txt
net localgroup administrators >> net_localgroup_admin.txt
wmic startup list full /format:hform >> startup.html
ipconfig /displaydns >> dns_cache.txt
schtasks /query /FO LIST /V >>schtask.txt
wmic process list full /format:hform >> process.html
wmic service list full /format:hform >> services.html
::wmic useraccount list full /format:hform >> user.html
wmic sysaccount list full /format:hform >> sysaccount.html
::wmic group list full /format:hform >> group.html
wmic logon list full /format:hform >> logonlog.html
wmic netlogin list full /format:hform >> netloginlog.html
wmic job list full /format:hform >> job.html

::Poweshell相关

::获取管道
PowerShell -Command "& {[System.IO.Directory]::GetFiles(\"\\.\\pipe\\\")}" >>pipe.txt
::Wmi后门
PowerShell -Command "& {Get-WmiObject -Namespace root/subscription -class __eventconsumer}" >>wmi_backdoor.txt
PowerShell -Command "& {Get-WmiObject -Namespace root/subscription -class __eventfilter}" >>wmi_backdoor.txt
PowerShell -Command "& {Get-WmiObject -Namespace root/subscription -class __filterToConsumerbinding}" >>wmi_backdoor.txt
::获取剪贴板
PowerShell -Command "& {Get-Clipboard}" >>clip.txt

goto endd

:endd

::打包
echo 采集完成，开始打包数据……
set compress=powershell.exe Compress-Archive -Path "%dirname%" -DestinationPath "%dirname%.zip"
%compress%

echo=

cd\ 
if not exist %dirname%.zip (
	echo 打包失败，尝试使用7z打包……
	echo=
	"C:\Program Files\7-Zip\7z.exe" a %dirname%.zip %dirname%
) 
if not exist %dirname%.zip (
	cls
	echo *****打包失败，请手工打包目录%dirname%*****
) ^
else (
	rd /s /q %dirname%
	echo=
	echo 打包成功，数据保存于%dirname%.zip
)

echo=
echo 按任意键退出…… &pause >nul