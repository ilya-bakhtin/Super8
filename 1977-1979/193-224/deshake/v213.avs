import("..\..\common.avs")
global s8_clip = "v213"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v213 = LSMASHVideoSource(dst_dir + "v213m.mp4")
v213 = v213.ConvertToRGB32FromProps(interlaced=false)
return v213

