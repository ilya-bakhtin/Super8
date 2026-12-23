import("..\..\common.avs")
global s8_clip = "v364"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v364 = LSMASHVideoSource(dst_dir + "v364m.mp4")
v364 = v364.ConvertToRGB32FromProps(interlaced=false)
return v364

