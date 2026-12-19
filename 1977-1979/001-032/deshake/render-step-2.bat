setlocal
call "%~dp0..\..\tools.bat" || exit /b 1

rem pass 2, part 2 (vNNN-2.avs: dust removal + SMDegrain on vNNNd.mp4) -> vNNNf.mp4, the input of the colour stage
rem %1 = output folder (n:\... or \\seiki5\n\...)
rem %2 = vNNN-2.avs (render-2.bat from template-2.render: prepare_avs has no bare clip name there), clip = vNNN
SET clip=%~n2
SET clip=%clip:-2=%

rem one ffmpeg, as in render-step.bat: libx265 lossless 4:4:4 all-intra, full range, BT.709 matrix, silent AAC track
"%FFMPEG%" -hide_banner -loglevel level+error -stats -i "%2" -f lavfi -i anullsrc=r=48000:cl=stereo -map 0:v -map 1:a -shortest ^
  -vf setsar=1 -c:v libx265 -preset slow -x265-params lossless=1:bframes=0:keyint=1:range=full:colormatrix=bt709 -tag:v hvc1 ^
  -c:a aac -b:a 384k -y "%1\%clip%f.mp4"
