import("..\..\common.avs")
global s8_clip = "v58"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v58 = LSMASHVideoSource(dst_dir + "v58m.mp4")
v58 = v58.ConvertToRGB32FromProps(interlaced=false)
return v58

