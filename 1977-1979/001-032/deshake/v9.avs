import("..\..\common.avs")
global s8_clip = "v9"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v9 = LSMASHVideoSource(dst_dir + "v9m.mp4")
v9 = v9.ConvertToRGB32FromProps(interlaced=false)
return v9

