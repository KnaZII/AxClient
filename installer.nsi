!include "MUI2.nsh"
!include "x64.nsh"

Name "AxClient"
OutFile "AxClientSetup.exe"
InstallDir "$PROGRAMFILES64\AxClient"
RequestExecutionLevel admin
SetCompressor lzma

!define MUI_ABORTWARNING
!define MUI_ICON "${NSISDIR}\Contrib\Graphics\Icons\modern-install.ico"
!define MUI_UNICON "${NSISDIR}\Contrib\Graphics\Icons\modern-uninstall.ico"

; Auto-run after install
!define MUI_FINISHPAGE_RUN "$INSTDIR\AxClient.exe"

; Pages
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH

!insertmacro MUI_LANGUAGE "English"
!insertmacro MUI_LANGUAGE "Russian"

Section "AxClient" SecAxClient
  SetOutPath "$INSTDIR"
  
  ; Files
  File "build\Release\AxClient.exe"
  
  ; Shortcuts
  CreateDirectory "$SMPROGRAMS\AxClient"
  CreateShortcut "$SMPROGRAMS\AxClient\AxClient.lnk" "$INSTDIR\AxClient.exe"
  CreateShortcut "$DESKTOP\AxClient.lnk" "$INSTDIR\AxClient.exe"
  
  ; Uninstaller
  WriteUninstaller "$INSTDIR\uninstall.exe"
  
  ; Registry for Add/Remove programs
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\AxClient" "DisplayName" "AxClient"
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\AxClient" "UninstallString" "$\"$INSTDIR\uninstall.exe$\""
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\AxClient" "DisplayIcon" "$\"$INSTDIR\AxClient.exe$\""
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\AxClient" "Publisher" "AxSystem"
SectionEnd

Section "Uninstall"
  Delete "$INSTDIR\AxClient.exe"
  Delete "$INSTDIR\uninstall.exe"
  RMDir "$INSTDIR"
  
  Delete "$SMPROGRAMS\AxClient\AxClient.lnk"
  RMDir "$SMPROGRAMS\AxClient"
  Delete "$DESKTOP\AxClient.lnk"
  
  DeleteRegKey HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\AxClient"
SectionEnd
