import("..\..\common.avs")
global s8_clip = "v282"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v282 = LSMASHVideoSource(dst_dir + "v282m.mp4")
v282 = v282.ConvertToRGB32FromProps(interlaced=false)
return v282

