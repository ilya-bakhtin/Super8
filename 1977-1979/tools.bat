@rem Tool paths for the render-steps, so that the same scripts run on this laptop and on seiki15.
@rem Called by every render-step.bat: call "%~dp0..\..\tools.bat" (combined: "%~dp0..\tools.bat"). Sets FFMPEG.
@rem The render-steps need only ffmpeg (a gyan.dev build: AviSynth input, libx265, aac); no x265.exe, no MP4Box.
@set "FFMPEG=C:\Users\ilx\wrk\ffmpeg\ffmpeg.exe"
@if not exist "%FFMPEG%" set "FFMPEG=D:\Program Files\ffmpeg\bin\ffmpeg.exe"
@if not exist "%FFMPEG%" (echo tools.bat: ffmpeg.exe not found & exit /b 1)
@exit /b 0
