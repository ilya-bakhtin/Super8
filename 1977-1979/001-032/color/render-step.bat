setlocal
call "%~dp0..\..\tools.bat" || exit /b 1

rem %1 = output folder (n:\... or \\seiki5\n\...), %2 = clip (vNNN)

rem "cmd.exe" /c ""D:\Program Files\MeGUI\tools\ffmpeg\ffmpeg.exe" -loglevel level+error -i "%2r.avs" -strict -1 -f yuv4mpegpipe - | "D:\Program Files\MeGUI\tools\x265\vs2019\x265.exe" --crf 12 --preset=slow --tune grain --sar 1:1 -o "%1\%2.h265" --y4m -"
rem "C:\Users\ilx\wrk\ffmpeg\ffmpeg.exe" -hwaccel qsv   -i "%2r.avs" -c:v hevc_qsv -preset veryslow -global_quality 6          -y "%1\%2.h265"
rem "C:\Users\ilx\wrk\ffmpeg\ffmpeg.exe" -hwaccel dxva2 -i "%2r.avs" -c:v hevc_amf -quality 0 -level 6 -rc 0 -qp_i 23 -qp_p 23 -y "%1\%2.h265"

rem One ffmpeg writes the mp4 (until 2026-12: ffmpeg | x265.exe -> .h265, ffprobe frame count, anullsrc -> .m4a, MP4Box, see git):
rem libx265 lossless 4:4:4, no B-frames, all-intra (keyint 1), limited range, BT.709. Silent AAC track (the TV shows a banner for
rem video-only mp4s) from anullsrc, cut at the end of the video.
"%FFMPEG%" -hide_banner -loglevel level+error -stats -i "%2r.avs" -f lavfi -i anullsrc=r=48000:cl=stereo -map 0:v -map 1:a -shortest ^
  -vf setsar=1 -c:v libx265 -preset slow -x265-params lossless=1:bframes=0:keyint=1:range=limited:colormatrix=bt709:colorprim=bt709:transfer=bt709 -tag:v hvc1 ^
  -c:a aac -b:a 384k -y "%1\%2rc.mp4"
