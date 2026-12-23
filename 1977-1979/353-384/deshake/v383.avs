import("..\..\common.avs")
global s8_clip = "v383"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v383 = LSMASHVideoSource(dst_dir + "v383m.mp4")
v383 = v383.ConvertToRGB32FromProps(interlaced=false)
return v383

