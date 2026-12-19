global source_dir = ScriptDir()    # the film folder (was the laptop path); the deshake scripts set their own source_dir
global destination_dir = "\\seiki5\n\Media\video\Super8\wrk\1977-1979\"
global dst_dir = "\\seiki5\n\Media\video\Super8\wrk\1977-1979\"

# mvtools2 runs multithreaded inside (mt=true, avstp.dll) and splits each frame into one strip per avstp thread. The vectors at
# the strip borders depend on the strip count, so the output depended on the machine's logical CPUs (laptop 12, seiki15 6).
# Fixed at 6: byte-identical frames on both machines at full speed (12 made seiki15's deshake part 2 65 % slower; 1 = mt=false
# slows SMDegrain). 2026-12-19, tests\2026-12-19-s15-determinism. An assignment, so that an Import does not change "last".
avstp_threads = BlankClip(length = 1).avstp_set_threads(6)
