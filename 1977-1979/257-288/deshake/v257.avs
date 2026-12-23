import("..\..\common.avs")
global s8_clip = "v257"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v257 = LSMASHVideoSource(dst_dir + "v257m.mp4")
v257 = v257.ConvertToRGB32FromProps(interlaced=false)
return v257

