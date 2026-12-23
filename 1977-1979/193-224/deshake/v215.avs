import("..\..\common.avs")
global s8_clip = "v215"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v215 = LSMASHVideoSource(dst_dir + "v215m.mp4")
v215 = v215.ConvertToRGB32FromProps(interlaced=false)
return v215

