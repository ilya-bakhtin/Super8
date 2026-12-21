import("..\..\common.avs")
global s8_clip = "v97"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v97 = LSMASHVideoSource(dst_dir + "v97m.mp4")
v97 = v97.ConvertToRGB32FromProps(interlaced=false)
return v97

