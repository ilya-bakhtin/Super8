import("..\..\common.avs")
global s8_clip = "v6"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v6 = LSMASHVideoSource(dst_dir + "v6m.mp4")
v6 = v6.ConvertToRGB32FromProps(interlaced=false)
return v6

