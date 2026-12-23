import("..\..\common.avs")
global s8_clip = "v208"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v208 = LSMASHVideoSource(dst_dir + "v208m.mp4")
v208 = v208.ConvertToRGB32FromProps(interlaced=false)
return v208

