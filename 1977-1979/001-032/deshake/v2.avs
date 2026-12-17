import("..\..\common.avs")
global s8_clip = "v2"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v2 = LSMASHVideoSource(dst_dir + "v2m.mp4")
v2 = v2.ConvertToRGB32FromProps(interlaced=false)
return v2

