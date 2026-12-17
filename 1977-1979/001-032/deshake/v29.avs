import("..\..\common.avs")
global s8_clip = "v29"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v29 = LSMASHVideoSource(dst_dir + "v29m.mp4")
v29 = v29.ConvertToRGB32FromProps(interlaced=false)
return v29

