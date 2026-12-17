import("..\..\common.avs")
global s8_clip = "v12"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v12 = LSMASHVideoSource(dst_dir + "v12m.mp4")
v12 = v12.ConvertToRGB32FromProps(interlaced=false)
return v12

