import("..\..\common.avs")
global s8_clip = "v265"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v265 = LSMASHVideoSource(dst_dir + "v265m.mp4")
v265 = v265.ConvertToRGB32FromProps(interlaced=false)
return v265

