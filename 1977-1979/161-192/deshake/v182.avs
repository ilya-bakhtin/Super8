import("..\..\common.avs")
global s8_clip = "v182"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v182 = LSMASHVideoSource(dst_dir + "v182m.mp4")
v182 = v182.ConvertToRGB32FromProps(interlaced=false)
return v182

