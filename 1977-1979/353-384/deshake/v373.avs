import("..\..\common.avs")
global s8_clip = "v373"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v373 = LSMASHVideoSource(dst_dir + "v373m.mp4")
v373 = v373.ConvertToRGB32FromProps(interlaced=false)
return v373

