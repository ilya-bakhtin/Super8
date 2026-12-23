import("..\..\common.avs")
global s8_clip = "v212"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v212 = LSMASHVideoSource(dst_dir + "v212m.mp4")
v212 = v212.ConvertToRGB32FromProps(interlaced=false)
return v212

