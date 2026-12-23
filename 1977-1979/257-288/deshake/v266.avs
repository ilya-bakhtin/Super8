import("..\..\common.avs")
global s8_clip = "v266"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v266 = LSMASHVideoSource(dst_dir + "v266m.mp4")
v266 = v266.ConvertToRGB32FromProps(interlaced=false)
return v266

