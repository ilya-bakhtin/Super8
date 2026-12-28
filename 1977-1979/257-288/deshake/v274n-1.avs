# v274 part 1 WITHOUT its scratch filters (deScratchFilm / deScratchMC), otherwise v274-1.avs: same pass-1 log and Deshaker pass 2,
# so the same geometry as v274d.mp4. Output v274nd.mp4 (deshake\render-step.bat <dir> v274n). v274-2.avs takes the ski poles of
# 166-190 from it, which the scratch filters broke (user 2026-12-28, tests\2026-12-27-v274-poles). Render it with v274-1.avs.
SetFilterMTMode("Deshaker", MT_SERIALIZED)

import("..\..\s8_functions.avs")
import("..\..\spots.avs")
import("..\..\common.avs")
global s8_clip = "v274"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")

# this folder (the pass-1 logs): ScriptDir() instead of the path prepare_avs wrote in, so the script runs on any machine
source_dir = ScriptDir()

deshaker_vdf = "C:\Program Files\VirtualDub\plugins64\Deshaker_64.vdf"
deshaker_vdf = Exist(deshaker_vdf) ? deshaker_vdf : "D:\Program Files\VirtualDub\plugins64\Deshaker_64.vdf"    # seiki15
LoadVirtualdubPlugin(deshaker_vdf, "Deshaker", preroll=30)

#v274 = LSMASHVideoSource(dst_dir + "v274m.mp4")

# Prefetch before Deshaker: Deshaker is serialized, so its input is computed in parallel ahead of it, not inside its lock
v274 = v274.Prefetch(6)     # no scratch filters here (see the header)

v274 = v274.ConvertToRGB32FromProps(interlaced=false)

v274 = v274 + v274.loop(30, 0, 0).trim(0, 29)

config = "19|2|30|4|1|0|1|0|640|480|0|1|100|100|100|100|4|1|0|2|2|30|300|4|" + source_dir + "v274.log|0|0|0|0|0|0|0|0|0|0|0|0|0|1|15|15|0.0015|0.0015|1|1|30|30|0|0|0|0|1|1|1|10|1000|1|88|1|1|20|5000|100|20|1|0|ff00ff"

v274 = v274.Deshaker(config).trim(30, 0)

v274 = v274.convertToYV24(interlaced=false, matrix="PC.709")
# no temporal filter after Deshaker here: their out-of-order requests make Deshaker re-run its 30-frame preroll again
# and again. Dust removal and SMDegrain are the next render (vNNN-2.avs, reads vNNNd.mp4); no Prefetch after Deshaker

return v274

