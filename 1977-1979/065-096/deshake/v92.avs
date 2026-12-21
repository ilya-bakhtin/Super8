import("..\..\common.avs")
global s8_clip = "v92"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v92 = LSMASHVideoSource(dst_dir + "v92m.mp4")
v92 = v92.ConvertToRGB32FromProps(interlaced=false)
return v92

