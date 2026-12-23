import("..\..\common.avs")
global s8_clip = "v297"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v297 = LSMASHVideoSource(dst_dir + "v297m.mp4")
v297 = v297.ConvertToRGB32FromProps(interlaced=false)
return v297

