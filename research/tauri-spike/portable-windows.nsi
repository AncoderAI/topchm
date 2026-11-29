Unicode true
Name "topchm"
Icon "${TOPCHM_ICON}"
OutFile "${TOPCHM_OUTPUT}"
RequestExecutionLevel user
SilentInstall silent
SetCompressor /SOLID lzma

Section
    InitPluginsDir
    SetOutPath "$PLUGINSDIR\topchm"
    File "${TOPCHM_PAYLOAD}\ancoder-tauri-spike.exe"
    File /r "${TOPCHM_PAYLOAD}\probe-sidecar"
    ClearErrors
    ExecWait '"$OUTDIR\ancoder-tauri-spike.exe"' $0
    IfErrors launch_failed
    SetErrorLevel $0
    Goto done

launch_failed:
    MessageBox MB_OK|MB_ICONSTOP "topchm could not be started."
    SetErrorLevel 1
done:
    SetOutPath "$EXEDIR"
SectionEnd
