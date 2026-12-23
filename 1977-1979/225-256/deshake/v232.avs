import("..\..\common.avs")
global s8_clip = "v232"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v232 = LSMASHVideoSource(dst_dir + "v232m.mp4")
v232 = v232.ConvertToRGB32FromProps(interlaced=false)
return v232

