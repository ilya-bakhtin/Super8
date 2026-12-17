import("..\..\common.avs")
global s8_clip = "$$$clip$$$"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#$$$clip$$$ = LSMASHVideoSource(dst_dir + "$$$clip$$$m.mp4")
$$$clip$$$ = $$$clip$$$.ConvertToRGB32FromProps(interlaced=false)
return $$$clip$$$
