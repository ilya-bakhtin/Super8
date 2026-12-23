@echo off
rem One clip through all stages of the re-render pipeline: render_one_clip.bat <N> [<output dir>]
rem (deshake part 1 -> vNd.mp4, part 2 -> vNf.mp4, colour -> vNrc.mp4, sharp -> vNr.mp4). Pass 1 (VirtualDub, writes
rem deshake\vN.log) only when the log must be made again: un-rem the vdub64 line (paths of the machine prepare_avs ran on).
setlocal
set "OUT=%~2"
if "%OUT%"=="" set "OUT=\\seiki5\n\Media\video\Super8\wrk\1977-1979"
rem started from a Claude Code shell, which sets NoDefaultCurrentDirectoryInExePath=1: the render-step*.bat are called by bare name
set "NoDefaultCurrentDirectoryInExePath="
cd /d "%~dp0deshake"
rem "C:\Program Files\VirtualDub\vdub64.exe" /s "%~dp0deshake\v%1.vdscript"
call render-step.bat "%OUT%" v%1
call render-step-2.bat "%OUT%" v%1-2.avs
cd /d "%~dp0color"
call render-step.bat "%OUT%" v%1
cd /d "%~dp0sharp"
call render-step.bat "%OUT%" v%1
cd /d "%~dp0"
