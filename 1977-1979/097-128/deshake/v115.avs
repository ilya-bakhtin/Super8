import("..\..\common.avs")
global s8_clip = "v115"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v115 = LSMASHVideoSource(dst_dir + "v115m.mp4")
v115 = v115.ConvertToRGB32FromProps(interlaced=false)
return v115

