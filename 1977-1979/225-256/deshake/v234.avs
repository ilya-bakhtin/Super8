import("..\..\common.avs")
global s8_clip = "v234"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v234 = LSMASHVideoSource(dst_dir + "v234m.mp4")
v234 = v234.ConvertToRGB32FromProps(interlaced=false)
return v234

