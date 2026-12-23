import("..\..\common.avs")
global s8_clip = "v332"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v332 = LSMASHVideoSource(dst_dir + "v332m.mp4")
v332 = v332.ConvertToRGB32FromProps(interlaced=false)
return v332

