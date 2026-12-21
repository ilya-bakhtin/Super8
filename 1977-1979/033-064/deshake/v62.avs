import("..\..\common.avs")
global s8_clip = "v62"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v62 = LSMASHVideoSource(dst_dir + "v62m.mp4")
v62 = v62.ConvertToRGB32FromProps(interlaced=false)
return v62

