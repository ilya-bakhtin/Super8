import("..\..\common.avs")
global s8_clip = "v285"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v285 = LSMASHVideoSource(dst_dir + "v285m.mp4")
v285 = v285.ConvertToRGB32FromProps(interlaced=false)
return v285

