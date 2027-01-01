[Setup]
AppId=BloodHand.Community.Desktop
AppName=BloodHand
AppVersion={#AppVersion}
AppPublisher=BloodHand contributors
AppSupportURL=https://github.com/DDDFXYqiming/BloodHand/issues
DefaultDirName={localappdata}\Programs\BloodHand
DefaultGroupName=BloodHand
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0
DisableProgramGroupPage=yes
UsePreviousAppDir=yes
OutputBaseFilename=BloodHand-Setup-{#AppVersion}
SetupIconFile={#AppRoot}\assets\bloodhand.ico
UninstallDisplayIcon={app}\assets\bloodhand.ico
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
CloseApplications=no
RestartApplications=no

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "{#AppRoot}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\BloodHand"; Filename: "{app}\bloodhand.exe"; Parameters: "desktop"; WorkingDir: "{%USERPROFILE}"; IconFilename: "{app}\assets\bloodhand.ico"; Flags: runminimized
Name: "{userdesktop}\BloodHand"; Filename: "{app}\bloodhand.exe"; Parameters: "desktop"; WorkingDir: "{%USERPROFILE}"; IconFilename: "{app}\assets\bloodhand.ico"; Flags: runminimized; Tasks: desktopicon
