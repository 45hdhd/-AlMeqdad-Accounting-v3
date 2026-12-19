; Inno Setup Script for Al-Meqdad Advertising Accounting System
#define MyAppName "نظام المقداد المحاسبي"
#define MyAppVersion "2.0.0"
#define MyAppExeName "AlMeqdadAccounting.exe"

[Setup]
AppName={#MyAppName}
AppVersion={#MyAppVersion}
DefaultDirName={autopf}\AlMeqdadAccounting
DefaultGroupName={#MyAppName}
OutputDir=installer_output
OutputBaseFilename=AlMeqdadAccounting_Setup_v2.0
Compression=lzma
SolidCompression=yes
PrivilegesRequired=lowest

[Files]
Source: "dist\AlMeqdadAccounting\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"
