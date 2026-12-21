import("..\..\common.avs")
global s8_clip = "v83"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v83 = LSMASHVideoSource(dst_dir + "v83m.mp4")
v83 = v83.ConvertToRGB32FromProps(interlaced=false)
return v83

