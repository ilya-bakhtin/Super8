import("..\..\common.avs")
global s8_clip = "v288"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v288 = LSMASHVideoSource(dst_dir + "v288m.mp4")
v288 = v288.ConvertToRGB32FromProps(interlaced=false)
return v288

