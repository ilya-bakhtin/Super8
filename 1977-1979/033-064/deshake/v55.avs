import("..\..\common.avs")
global s8_clip = "v55"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v55 = LSMASHVideoSource(dst_dir + "v55m.mp4")
v55 = v55.ConvertToRGB32FromProps(interlaced=false)
return v55

