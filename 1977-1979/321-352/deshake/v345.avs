import("..\..\common.avs")
global s8_clip = "v345"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v345 = LSMASHVideoSource(dst_dir + "v345m.mp4")
v345 = v345.ConvertToRGB32FromProps(interlaced=false)
return v345

