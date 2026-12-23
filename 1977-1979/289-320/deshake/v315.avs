import("..\..\common.avs")
global s8_clip = "v315"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v315 = LSMASHVideoSource(dst_dir + "v315m.mp4")
v315 = v315.ConvertToRGB32FromProps(interlaced=false)
return v315

