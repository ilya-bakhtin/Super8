setlocal
SET dir=%1
SET dir_ds=%dir:\=\\%
SET dir_f=%dir:n:\=e:\%
SET dir_f=%dir_f:video\=video\tmp\%
SET dir_f_ds=%dir_f:\=\\%

rem pass 2, part 2 (vNNN-2.avs: dust removal + SMDegrain on vNNNd.mp4) -> vNNNf.mp4, the input of the colour stage
rem %2 = vNNN-2.avs (render-2.bat from template-2.render: prepare_avs has no bare clip name there), clip = vNNN
SET clip=%~n2
SET clip=%clip:-2=%

    "cmd.exe" /c ""C:\Users\ilx\wrk\ffmpeg\ffmpeg.exe"             -loglevel level+error -i "%2" -strict -1 -f yuv4mpegpipe - | "C:\Users\ilx\wrk\x265\x265.exe"                    --lossless --preset=slow --bframes 0 --sar 1:1 --range full --colormatrix bt709 -o "%1\%clip%-2.h265" --y4m -"

    "C:\Users\ilx\wrk\ffmpeg\ffmpeg.exe"             -i "%2" -vn -c:a aac -b:a 384k "%1\%clip%-2.m4a"

mkdir "%dir_f%"
    "C:\Program Files\GPAC\mp4box.exe"               -add "%1\%clip%-2.h265#trackID=1:fps=18.0:par=1:1:name=" -add "%1\%clip%-2.m4a#trackID=1:name=" -tmp "%dir_f_ds%" -new "%1\%clip%f.mp4"
rmdir "%dir_f%"

del "%1\%clip%-2.h265"
del "%1\%clip%-2.m4a"
