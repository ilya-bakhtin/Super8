import("..\..\common.avs")
global s8_clip = "v203"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v203 = LSMASHVideoSource(dst_dir + "v203m.mp4")
v203 = v203.ConvertToRGB32FromProps(interlaced=false)
return v203

