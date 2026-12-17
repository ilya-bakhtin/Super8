SetFilterMTMode("Deshaker", MT_SERIALIZED)

import("..\..\s8_functions.avs")
import("..\..\spots.avs")
import("..\..\common.avs")
global s8_clip = "$$$clip$$$"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")

source_dir = "$$$dir_ds$$$"

LoadVirtualdubPlugin("C:\Program Files\VirtualDub\plugins64\Deshaker_64.vdf", "Deshaker", preroll=30)

#$$$clip$$$ = LSMASHVideoSource(dst_dir + "$$$clip$$$m.mp4")

# scratches on the raw clip (spots.avs): long ones that stay on the film (scene motion from the pass-1 log), then short ones.
# Prefetch before Deshaker: Deshaker is serialized, so its input is computed in parallel ahead of it, not inside its lock
$$$clip$$$ = $$$clip$$$.deScratchFilm(source_dir + "$$$clip$$$.log").deScratchMC().Prefetch(6)

$$$clip$$$ = $$$clip$$$.ConvertToRGB32FromProps(interlaced=false)

$$$clip$$$ = $$$clip$$$ + $$$clip$$$.loop(30, 0, 0).trim(0, 29)

config = "19|2|30|4|1|0|1|0|640|480|0|1|100|100|100|100|4|1|0|2|2|30|300|4|" + source_dir + "$$$clip$$$.log|0|0|0|0|0|0|0|0|0|0|0|0|0|1|15|15|0.0015|0.0015|1|1|30|30|0|0|0|0|1|1|1|10|1000|1|88|1|1|20|5000|100|20|1|0|ff00ff"

$$$clip$$$ = $$$clip$$$.Deshaker(config).trim(30, 0)

$$$clip$$$ = $$$clip$$$.convertToYV24(interlaced=false, matrix="PC.709")
# no temporal filter after Deshaker here: their out-of-order requests make Deshaker re-run its 30-frame preroll again
# and again. Dust removal and SMDegrain are the next render (vNNN-2.avs, reads vNNNd.mp4); no Prefetch after Deshaker

va = BlankClip($$$clip$$$, audio_rate = 48000, channels = 2).killVideo
$$$clip$$$ = $$$clip$$$.audioDub(va)

return $$$clip$$$
