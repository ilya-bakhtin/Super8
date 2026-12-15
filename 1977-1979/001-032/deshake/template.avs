import("..\..\common.avs")
import("..\1977-1979.avs")
#$$$clip$$$ = LSMASHVideoSource(dst_dir + "$$$clip$$$m.mp4")
$$$clip$$$ = $$$clip$$$.ConvertToRGB32FromProps(interlaced=false)
return $$$clip$$$
