import("..\..\common.avs")
global s8_clip = "v71"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v71 = LSMASHVideoSource(dst_dir + "v71m.mp4")
v71 = v71.ConvertToRGB32FromProps(interlaced=false)
return v71

