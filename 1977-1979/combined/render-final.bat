@echo off
setlocal
rem Final film (final.avs): one render per section, final\1977-1979-NNN-MMM.avs -> <out>\1977-1979-NNN-MMM.mp4, then the
rem 13 parts are joined without re-encoding -> <out>\1977-1979.mp4. Render every section on the same machine: RIFE gives
rem the same frames only on the same GPU (the laptop: its Radeon is the faster one).
rem %1 = output folder (n:\... or \\seiki5\n\...); more arguments = render only these sections (e.g. 129-160 161-192), no join.
rem A render stopped in the middle leaves a broken part: render that section again by name, then run without sections
rem only if every part is complete (the join takes the 13 files as they are; to join alone, use the last two commands).
set "HERE=%~dp0"
set "OUT=%~1"
if "%OUT%"=="" (
  echo usage: render-final.bat output-folder [section ...]
  exit /b 1
)
call "%HERE%..\tools.bat" || exit /b 1
if not exist "%OUT%\" mkdir "%OUT%" || exit /b 1
set "ALL=001-032 033-064 065-096 097-128 129-160 161-192 193-224 225-256 257-288 289-320 321-352 353-384 385-411"
set "ONLY="
:args
shift
if "%~1"=="" goto run
set "ONLY=%ONLY% %~1"
goto args
:run
set "SECTIONS=%ALL%"
if defined ONLY set "SECTIONS=%ONLY%"
pushd "%HERE%final" || exit /b 1
for %%s in (%SECTIONS%) do (
  echo === %%s
  call "%HERE%render-step.bat" "%OUT%" 1977-1979-%%s || (popd & exit /b 1)
)
popd
if defined ONLY exit /b 0
rem join: ffmpeg's concat demuxer; the list sits next to the parts and names them relative to itself
set "LIST=%OUT%\1977-1979-parts.txt"
(for %%s in (%ALL%) do echo file '1977-1979-%%s.mp4') > "%LIST%"
"%FFMPEG%" -hide_banner -loglevel level+error -f concat -safe 0 -i "%LIST%" -map 0 -c copy -tag:v hvc1 -y "%OUT%\1977-1979.mp4"
