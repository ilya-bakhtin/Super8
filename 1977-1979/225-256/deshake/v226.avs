import("..\..\common.avs")
global s8_clip = "v226"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v226 = LSMASHVideoSource(dst_dir + "v226m.mp4")
v226 = v226.ConvertToRGB32FromProps(interlaced=false)
return v226

