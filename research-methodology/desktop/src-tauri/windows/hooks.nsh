!macro NSIS_HOOK_POSTINSTALL
  CreateShortCut "$DESKTOP\Research Methodology.lnk" "$INSTDIR\research-methodology-desktop.exe"
!macroend

!macro NSIS_HOOK_PREUNINSTALL
  Delete "$DESKTOP\Research Methodology.lnk"
!macroend
