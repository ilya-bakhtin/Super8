SetFilterMTMode("Deshaker", MT_SERIALIZED)

import("..\..\s8_functions.avs")
import("..\..\spots.avs")
import("..\..\common.avs")
global s8_clip = "$$$clip$$$"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")

# this folder (the pass-1 logs): ScriptDir() instead of the path prepare_avs wrote in, so the script runs on any machine
source_dir = ScriptDir()

deshaker_vdf = "C:\Program Files\VirtualDub\plugins64\Deshaker_64.vdf"
deshaker_vdf = Exist(deshaker_vdf) ? deshaker_vdf : "D:\Program Files\VirtualDub\plugins64\Deshaker_64.vdf"    # seiki15
LoadVirtualdubPlugin(deshaker_vdf, "Deshaker", preroll=30)

#$$$clip$$$ = LSMASHVideoSource(dst_dir + "$$$clip$$$m.mp4")

# scratches on the raw clip (spots.avs): long ones that stay on the film (scene motion from the pass-1 log), then short ones.
# Prefetch before Deshaker: Deshaker is serialized, so its input is computed in parallel ahead of it, not inside its lock.
# chroma = true (colour film): the repaired pixels also lose the scratch's chroma profile
$$$clip$$$ = $$$clip$$$.deScratchFilm(source_dir + "$$$clip$$$.log", chroma = true).deScratchMC(chroma = true).Prefetch(6)

$$$clip$$$ = $$$clip$$$.ConvertToRGB32FromProps(interlaced=false)

$$$clip$$$ = $$$clip$$$ + $$$clip$$$.loop(30, 0, 0).trim(0, 29)

config = "19|2|30|4|1|0|1|0|640|480|0|1|100|100|100|100|4|1|0|2|2|30|300|4|" + source_dir + "$$$clip$$$.log|0|0|0|0|0|0|0|0|0|0|0|0|0|1|15|15|0.0015|0.0015|1|1|30|30|0|0|0|0|1|1|1|10|1000|1|88|1|1|20|5000|100|20|1|0|ff00ff"

$$$clip$$$ = $$$clip$$$.Deshaker(config).trim(30, 0)

$$$clip$$$ = $$$clip$$$.convertToYV24(interlaced=false, matrix="PC.709")
# no temporal filter after Deshaker here: their out-of-order requests make Deshaker re-run its 30-frame preroll again
# and again. Dust removal and SMDegrain are the next render (vNNN-2.avs, reads vNNNd.mp4); no Prefetch after Deshaker

return $$$clip$$$
