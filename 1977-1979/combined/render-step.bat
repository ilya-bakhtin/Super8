setlocal
call "%~dp0..\tools.bat" || exit /b 1

rem %1 = output folder (n:\... or \\seiki5\n\...), %2 = script name without .avs (1977-1979)

rem "cmd.exe" /c ""D:\Program Files\MeGUI\tools\ffmpeg\ffmpeg.exe" -loglevel level+error -i "%2.avs" -strict -1 -f yuv4mpegpipe - | "D:\Program Files\MeGUI\tools\x265\vs2019\x265.exe" --crf 21 --preset=slow --tune grain --sar 1:1 -o "%1\%2.h265" --y4m -"
rem "D:\Program Files\MeGUI\tools\ffmpeg\ffmpeg.exe" -hwaccel qsv -i "%2.avs" -c:v hevc_qsv -preset veryslow -global_quality 6 -y "%1\%2.h265"

rem One ffmpeg writes the mp4 (until 2026-12: ffmpeg | x265.exe -> .h265, a second ffmpeg for the script's audio -> .m4a, MP4Box;
rem see git): video and the script's own (blank) audio in one pass, so the script is opened once.
rem libx265 crf 21, preset slow, tune grain (the same settings as x265.exe before; libx265 is a newer x265 version).
rem The colour tags are set here: ffmpeg would otherwise copy them from frame 0 of the script (x265.exe wrote none;
rem players take an untagged HD file as limited range BT.709, which is what the clips are).
"%FFMPEG%" -hide_banner -loglevel level+error -stats -i "%2.avs" -map 0:v -map 0:a ^
  -vf setsar=1 -c:v libx265 -crf 21 -preset slow -tune grain -x265-params range=limited:colormatrix=bt709:colorprim=bt709:transfer=bt709 -tag:v hvc1 ^
  -c:a aac -b:a 384k -y "%1\%2.mp4"
