!macro NSIS_HOOK_POSTINSTALL
  WriteRegStr HKCU "Software\Classes\Directory\shell\topchm.OpenFolder" "" "Open with topchm"
  WriteRegStr HKCU "Software\Classes\Directory\shell\topchm.OpenFolder" "Icon" '"$INSTDIR\${MAINBINARYNAME}.exe"'
  WriteRegStr HKCU "Software\Classes\Directory\shell\topchm.OpenFolder\command" "" '"$INSTDIR\${MAINBINARYNAME}.exe" --open-folder "%1"'
  WriteRegStr HKCU "Software\Classes\Directory\Background\shell\topchm.OpenFolder" "" "Open with topchm"
  WriteRegStr HKCU "Software\Classes\Directory\Background\shell\topchm.OpenFolder" "Icon" '"$INSTDIR\${MAINBINARYNAME}.exe"'
  WriteRegStr HKCU "Software\Classes\Directory\Background\shell\topchm.OpenFolder\command" "" '"$INSTDIR\${MAINBINARYNAME}.exe" --open-folder "%V"'
!macroend

!macro NSIS_HOOK_POSTUNINSTALL
  DeleteRegKey HKCU "Software\Classes\Directory\shell\topchm.OpenFolder"
  DeleteRegKey HKCU "Software\Classes\Directory\Background\shell\topchm.OpenFolder"
!macroend
