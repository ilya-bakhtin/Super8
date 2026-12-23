import("..\..\common.avs")
global s8_clip = "v252"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v252 = LSMASHVideoSource(dst_dir + "v252m.mp4")
v252 = v252.ConvertToRGB32FromProps(interlaced=false)
return v252

