import("..\..\common.avs")
global s8_clip = "v137"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v137 = LSMASHVideoSource(dst_dir + "v137m.mp4")
v137 = v137.ConvertToRGB32FromProps(interlaced=false)
return v137

