import("..\..\common.avs")
global s8_clip = "v244"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v244 = LSMASHVideoSource(dst_dir + "v244m.mp4")
v244 = v244.ConvertToRGB32FromProps(interlaced=false)
return v244

