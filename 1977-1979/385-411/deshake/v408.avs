import("..\..\common.avs")
global s8_clip = "v408"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v408 = LSMASHVideoSource(dst_dir + "v408m.mp4")
v408 = v408.ConvertToRGB32FromProps(interlaced=false)
return v408

