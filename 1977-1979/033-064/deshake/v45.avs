import("..\..\common.avs")
global s8_clip = "v45"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v45 = LSMASHVideoSource(dst_dir + "v45m.mp4")
v45 = v45.ConvertToRGB32FromProps(interlaced=false)
return v45

