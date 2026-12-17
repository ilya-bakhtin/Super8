SET dir=%1
SET dir_ds=%dir:\=\\%
SET dir_f=%dir:n:\=e:\%
SET dir_f=%dir_f:video\=video\tmp\%
SET dir_f_ds=%dir_f:\=\\%

rem pass 2, part 1 (vNNN-1.avs: descratch + Deshaker) -> vNNNd.mp4, lossless input of part 2 (vNNN-2.avs, render-step-2.bat)

rem "cmd.exe" /c ""D:\Program Files\MeGUI\tools\ffmpeg\ffmpeg.exe" -loglevel level+error -i "%2-1.avs" -strict -1 -f yuv4mpegpipe - | "D:\Program Files\MeGUI\tools\x265\vs2019\x265.exe" --crf 12 --preset=slow --tune grain --sar 1:1 -o "%1\%2.h265" --y4m -"
    "cmd.exe" /c ""C:\Users\ilx\wrk\ffmpeg\ffmpeg.exe"             -loglevel level+error -i "%2-1.avs" -strict -1 -f yuv4mpegpipe - | "C:\Users\ilx\wrk\x265\x265.exe"                    --lossless --preset=slow --bframes 0 --keyint 1 --sar 1:1 --range full --colormatrix bt709 -o "%1\%2.h265" --y4m -"

rem "C:\Users\ilx\wrk\ffmpeg\ffmpeg.exe" -hwaccel qsv   -i "%2-1.avs" -c:v hevc_qsv -preset veryslow -global_quality 6          -y "%1\%2.h265"
rem "C:\Users\ilx\wrk\ffmpeg\ffmpeg.exe" -hwaccel dxva2 -i "%2-1.avs" -c:v hevc_amf -quality 0 -level 6 -rc 0 -qp_i 23 -qp_p 23 -y "%1\%2.h265"

rem "D:\Program Files\MeGUI\tools\ffmpeg\ffmpeg.exe" -i "%2-1.avs" -vn -c:a aac -b:a 384k "%1\%2.m4a"
rem silent AAC track (the TV shows a banner for video-only mp4s): anullsrc as long as the video (frames / 18 fps),
rem instead of opening the script a second time for its blank audio
set frames=
    "C:\Users\ilx\wrk\ffmpeg\ffprobe.exe"            -v error -count_packets -select_streams v:0 -show_entries stream=nb_read_packets -of csv=p=0 "%1\%2.h265" > "%1\%2.frames"
set /p frames=<"%1\%2.frames"
del "%1\%2.frames"
set /a ms=frames*1000/18
    "C:\Users\ilx\wrk\ffmpeg\ffmpeg.exe"             -v error -y -f lavfi -i anullsrc=r=48000:cl=stereo -t %ms%ms -c:a aac -b:a 384k "%1\%2.m4a"

mkdir "%dir_f%"
rem "D:\Program Files\MeGUI\tools\mp4box\mp4box.exe" -add "%1\%2.h265#trackID=1:fps=18.0:par=1:1:name=" -add "%1\%2.m4a#trackID=1:name=" -tmp "%dir_f_ds%" -new "%1\%2f.mp4"
rem "C:\Program Files\GPAC\mp4box.exe"               -add "%1\%2.h265#trackID=1:fps=18.0:par=1:1:name=" -add "%1\%2.m4a#trackID=1:name=" -tmp "%dir_f_ds%" -new "%1\%2f.mp4"
    "C:\Program Files\GPAC\mp4box.exe"               -add "%1\%2.h265#trackID=1:fps=18.0:par=1:1:name=" -add "%1\%2.m4a#trackID=1:name=" -tmp "%dir_f_ds%" -new "%1\%2d.mp4"
rmdir "%dir_f%"

del "%1\%2.h265"
del "%1\%2.m4a"
