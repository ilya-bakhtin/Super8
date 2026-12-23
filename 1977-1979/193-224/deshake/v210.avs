import("..\..\common.avs")
global s8_clip = "v210"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v210 = LSMASHVideoSource(dst_dir + "v210m.mp4")
v210 = v210.ConvertToRGB32FromProps(interlaced=false)
return v210

