import("..\..\common.avs")
global s8_clip = "v275"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v275 = LSMASHVideoSource(dst_dir + "v275m.mp4")
v275 = v275.ConvertToRGB32FromProps(interlaced=false)
return v275

