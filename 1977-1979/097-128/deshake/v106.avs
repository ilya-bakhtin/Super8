import("..\..\common.avs")
global s8_clip = "v106"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v106 = LSMASHVideoSource(dst_dir + "v106m.mp4")
v106 = v106.ConvertToRGB32FromProps(interlaced=false)
return v106

