import("..\..\common.avs")
global s8_clip = "v264"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v264 = LSMASHVideoSource(dst_dir + "v264m.mp4")
v264 = v264.ConvertToRGB32FromProps(interlaced=false)
return v264

