; Balam Shell — Windows 11 Installer (Inno Setup 6)
; Per-user install into %LOCALAPPDATA%\Programs\BalamShell (no UAC required),
; compatible with in-app updates and `balam-shell.exe --update`.

#ifndef MyAppVersion
  #define MyAppVersion "0.7.0"
#endif
#ifndef MyAppExe
  #define MyAppExe "..\target\release\balam-shell.exe"
#endif

[Setup]
AppId=BalamShell
AppName=Balam Shell
AppVersion={#MyAppVersion}
AppVerName=Balam Shell {#MyAppVersion}
AppPublisher=BanBalam
AppPublisherURL=https://github.com/BanBalam/BalamShell-Taskbar
AppSupportURL=https://github.com/BanBalam/BalamShell-Taskbar/issues
AppUpdatesURL=https://github.com/BanBalam/BalamShell-Taskbar/releases
DefaultDirName={localappdata}\Programs\BalamShell
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
OutputDir=..\target\release
OutputBaseFilename=BalamShell-Setup
SetupIconFile=..\crates\shell\res\smooth.ico
UninstallDisplayIcon={app}\balam-shell.exe
UninstallDisplayName=Balam Shell
LicenseFile=..\LICENSE
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
CloseApplications=yes
ShowLanguageDialog=auto
MinVersion=10.0.22000

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"
Name: "spanish"; MessagesFile: "compiler:Languages\Spanish.isl"

[CustomMessages]
english.TaskGroupWindows=Windows integration:
english.TaskGroupShortcuts=Shortcuts:
english.TaskAutostart=Start Balam Shell automatically with Windows
english.TaskReplace=Replace the native Windows taskbar (uncheck to preview side-by-side)
english.TaskAutoHide=Auto-hide dock when apps are open or maximized
english.TaskDesktop=Create a Desktop shortcut
english.LaunchAfter=Launch Balam Shell now
english.PageTitle=Initial Appearance & Layout
english.PageSub=Choose how Balam Shell looks on first launch. You can change everything later in Settings.
english.LabelTheme=Color theme:
english.LabelFinish=Glass finish:
english.LabelLayout=Bar layout:
english.ThemeAuto=Auto (follow wallpaper & Windows)
english.ThemeDark=Dark
english.ThemeLight=Light
english.FinishLiquid=Liquid Glass (ultra-clear monochrome)
english.FinishPrism=Dichroic Prism (iridescent rim)
english.FinishObsidian=Obsidian (matte charcoal black)
english.FinishBrutalist=Neo-Brutalist (solid ink & hard shadow)
english.FinishClassic=Classic (frosted glass)
english.LayoutHybrid=Hybrid (Top Dynamic Island + Bottom Dock + Tray)
english.LayoutClassic=Classic (all islands on one edge)
english.AskDeleteData=Do you also want to delete your saved Balam Shell settings, pins, and notes?

spanish.TaskGroupWindows=Integración con Windows:
spanish.TaskGroupShortcuts=Accesos directos:
spanish.TaskAutostart=Iniciar Balam Shell automáticamente con Windows
spanish.TaskReplace=Reemplazar la barra de tareas de Windows (desmarca para probar al lado)
spanish.TaskAutoHide=Ocultar el dock automáticamente al abrir apps maximizadas
spanish.TaskDesktop=Crear acceso directo en el Escritorio
spanish.LaunchAfter=Abrir Balam Shell ahora
spanish.PageTitle=Apariencia y diseño inicial
spanish.PageSub=Elige cómo quieres que luzca Balam Shell al iniciar. Puedes cambiar todo después en Ajustes.
spanish.LabelTheme=Tema de color:
spanish.LabelFinish=Acabado de cristal:
spanish.LabelLayout=Disposición de la barra:
spanish.ThemeAuto=Automático (se adapta al fondo y a Windows)
spanish.ThemeDark=Oscuro
spanish.ThemeLight=Claro
spanish.FinishLiquid=Liquid Glass (cristal claro con brillo sutil)
spanish.FinishPrism=Dichroic Prism (borde prismático iridiscente)
spanish.FinishObsidian=Obsidian (negro mate con borde cristal)
spanish.FinishBrutalist=Neo-Brutalist (borde tinta y sombra sólida)
spanish.FinishClassic=Classic (vidrio esmerilado clásico)
spanish.LayoutHybrid=Híbrido (Isla Dinámica arriba + Dock abajo + Bandeja)
spanish.LayoutClassic=Clásico (todas las islas en un solo borde)
spanish.AskDeleteData=¿Deseas borrar también tu configuración, apps ancladas y notas de Balam Shell?

[Tasks]
Name: "autostart"; Description: "{cm:TaskAutostart}"; GroupDescription: "{cm:TaskGroupWindows}"
Name: "replacetaskbar"; Description: "{cm:TaskReplace}"; GroupDescription: "{cm:TaskGroupWindows}"
Name: "autohide"; Description: "{cm:TaskAutoHide}"; GroupDescription: "{cm:TaskGroupWindows}"
Name: "desktopicon"; Description: "{cm:TaskDesktop}"; GroupDescription: "{cm:TaskGroupShortcuts}"; Flags: unchecked

[Files]
Source: "{#MyAppExe}"; DestDir: "{app}"; DestName: "balam-shell.exe"; Flags: ignoreversion

[Icons]
Name: "{userprograms}\Balam Shell"; Filename: "{app}\balam-shell.exe"; Comment: "Liquid Glass desktop shell for Windows 11"
Name: "{userdesktop}\Balam Shell"; Filename: "{app}\balam-shell.exe"; Tasks: desktopicon

[Registry]
; Clean up legacy --install uninstall key so Installed Apps never shows duplicates.
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Uninstall\BalamShell"; Flags: deletekey
; Register autostart cleanly and clear any disabled StartupApproved flag.
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run"; ValueName: "Balam Shell"; Tasks: autostart; Flags: deletevalue
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Run"; ValueType: string; ValueName: "Balam Shell"; ValueData: """{app}\balam-shell.exe"""; Tasks: autostart; Flags: uninsdeletevalue

[UninstallRun]
Filename: "{app}\balam-shell.exe"; Parameters: "--quit"; Flags: runhidden waituntilterminated; RunOnceId: "QuitBalamShell"
Filename: "{app}\balam-shell.exe"; Parameters: "--restore"; Flags: runhidden waituntilterminated; RunOnceId: "RestoreWindowsTaskbar"

[Run]
Filename: "{app}\balam-shell.exe"; Description: "{cm:LaunchAfter}"; Flags: nowait postinstall skipifsilent

[Code]
var
  StylePage: TWizardPage;
  ThemeCombo: TNewComboBox;
  FinishCombo: TNewComboBox;
  LayoutCombo: TNewComboBox;

function ConfigFilePath(): String;
begin
  Result := ExpandConstant('{localappdata}\BalamShell\config.toml');
end;

procedure InitializeWizard();
var
  Lbl: TNewStaticText;
  TopPos: Integer;
begin
  StylePage := CreateCustomPage(
    wpSelectTasks,
    ExpandConstant('{cm:PageTitle}'),
    ExpandConstant('{cm:PageSub}')
  );

  TopPos := ScaleY(8);

  Lbl := TNewStaticText.Create(StylePage);
  Lbl.Parent := StylePage.Surface;
  Lbl.Caption := ExpandConstant('{cm:LabelTheme}');
  Lbl.Left := 0;
  Lbl.Top := TopPos;
  TopPos := TopPos + ScaleY(20);

  ThemeCombo := TNewComboBox.Create(StylePage);
  ThemeCombo.Parent := StylePage.Surface;
  ThemeCombo.Left := 0;
  ThemeCombo.Top := TopPos;
  ThemeCombo.Width := StylePage.SurfaceWidth;
  ThemeCombo.Style := csDropDownList;
  ThemeCombo.Items.Add(ExpandConstant('{cm:ThemeAuto}'));
  ThemeCombo.Items.Add(ExpandConstant('{cm:ThemeDark}'));
  ThemeCombo.Items.Add(ExpandConstant('{cm:ThemeLight}'));
  ThemeCombo.ItemIndex := 0;
  TopPos := TopPos + ScaleY(36);

  Lbl := TNewStaticText.Create(StylePage);
  Lbl.Parent := StylePage.Surface;
  Lbl.Caption := ExpandConstant('{cm:LabelFinish}');
  Lbl.Left := 0;
  Lbl.Top := TopPos;
  TopPos := TopPos + ScaleY(20);

  FinishCombo := TNewComboBox.Create(StylePage);
  FinishCombo.Parent := StylePage.Surface;
  FinishCombo.Left := 0;
  FinishCombo.Top := TopPos;
  FinishCombo.Width := StylePage.SurfaceWidth;
  FinishCombo.Style := csDropDownList;
  FinishCombo.Items.Add(ExpandConstant('{cm:FinishLiquid}'));
  FinishCombo.Items.Add(ExpandConstant('{cm:FinishPrism}'));
  FinishCombo.Items.Add(ExpandConstant('{cm:FinishObsidian}'));
  FinishCombo.Items.Add(ExpandConstant('{cm:FinishBrutalist}'));
  FinishCombo.Items.Add(ExpandConstant('{cm:FinishClassic}'));
  FinishCombo.ItemIndex := 0;
  TopPos := TopPos + ScaleY(36);

  Lbl := TNewStaticText.Create(StylePage);
  Lbl.Parent := StylePage.Surface;
  Lbl.Caption := ExpandConstant('{cm:LabelLayout}');
  Lbl.Left := 0;
  Lbl.Top := TopPos;
  TopPos := TopPos + ScaleY(20);

  LayoutCombo := TNewComboBox.Create(StylePage);
  LayoutCombo.Parent := StylePage.Surface;
  LayoutCombo.Left := 0;
  LayoutCombo.Top := TopPos;
  LayoutCombo.Width := StylePage.SurfaceWidth;
  LayoutCombo.Style := csDropDownList;
  LayoutCombo.Items.Add(ExpandConstant('{cm:LayoutHybrid}'));
  LayoutCombo.Items.Add(ExpandConstant('{cm:LayoutClassic}'));
  LayoutCombo.ItemIndex := 0;
end;

function ShouldSkipPage(PageID: Integer): Boolean;
begin
  // Preserve existing user config automatically when upgrading an existing install.
  Result := (PageID = StylePage.ID) and FileExists(ConfigFilePath());
end;

function PrepareToInstall(var NeedsRestart: Boolean): String;
var
  InstalledExe: String;
  ResultCode: Integer;
begin
  Result := '';
  InstalledExe := ExpandConstant('{app}\balam-shell.exe');
  if FileExists(InstalledExe) then
  begin
    Exec(InstalledExe, '--quit', '', SW_HIDE, ewWaitUntilTerminated, ResultCode);
    Sleep(400);
  end;
  DeleteFile(ExpandConstant('{app}\balam-shell.new.exe'));
  DeleteFile(ExpandConstant('{app}\balam-shell.old.exe'));
end;

procedure WriteInitialConfig();
var
  ConfigDir, ThemeVal, FinishVal, LayoutVal, HideVal, ReplaceVal, NotchVal, Toml: String;
begin
  if FileExists(ConfigFilePath()) then
    Exit;

  case ThemeCombo.ItemIndex of
    1: ThemeVal := 'dark';
    2: ThemeVal := 'light';
  else
    ThemeVal := 'auto';
  end;

  case FinishCombo.ItemIndex of
    0: FinishVal := 'liquid';
    1: FinishVal := 'prism';
    2: FinishVal := 'obsidian';
    3: FinishVal := 'brutalist';
  else
    FinishVal := 'classic';
  end;

  if LayoutCombo.ItemIndex = 1 then
  begin
    LayoutVal := 'classic';
    NotchVal := 'false';
  end
  else
  begin
    LayoutVal := 'hybrid';
    NotchVal := 'true';
  end;

  if WizardIsTaskSelected('replacetaskbar') then
    ReplaceVal := 'true'
  else
    ReplaceVal := 'false';

  if WizardIsTaskSelected('autohide') then
    HideVal := 'covered'
  else
    HideVal := 'never';

  ConfigDir := ExtractFileDir(ConfigFilePath());
  ForceDirectories(ConfigDir);

  Toml :=
    '[general]' + #13#10 +
    'replace_taskbar = ' + ReplaceVal + #13#10 +
    'welcomed = true' + #13#10 +
    'updates = true' + #13#10 +
    #13#10 +
    '[look]' + #13#10 +
    'theme = "' + ThemeVal + '"' + #13#10 +
    'glass = "live"' + #13#10 +
    'finish = "' + FinishVal + '"' + #13#10 +
    'tint = 0.24' + #13#10 +
    #13#10 +
    '[bar]' + #13#10 +
    'layout = "' + LayoutVal + '"' + #13#10 +
    'notch = ' + NotchVal + #13#10 +
    'hide = "' + HideVal + '"' + #13#10;

  SaveStringToFile(ConfigFilePath(), Toml, False);
end;

procedure CurStepChanged(CurStep: TSetupStep);
begin
  if CurStep = ssPostInstall then
    WriteInitialConfig();
end;

procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
var
  DataDir: String;
begin
  if CurUninstallStep = usPostUninstall then
  begin
    DataDir := ExpandConstant('{localappdata}\BalamShell');
    if DirExists(DataDir) and (not UninstallSilent) then
    begin
      if MsgBox(ExpandConstant('{cm:AskDeleteData}'), mbConfirmation, MB_YESNO or MB_DEFBUTTON2) = IDYES then
        DelTree(DataDir, True, True, True);
    end;
  end;
end;
