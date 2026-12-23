import("..\..\common.avs")
global s8_clip = "v185"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v185 = LSMASHVideoSource(dst_dir + "v185m.mp4")
v185 = v185.ConvertToRGB32FromProps(interlaced=false)
return v185

