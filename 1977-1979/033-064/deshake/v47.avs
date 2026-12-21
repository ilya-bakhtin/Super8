import("..\..\common.avs")
global s8_clip = "v47"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v47 = LSMASHVideoSource(dst_dir + "v47m.mp4")
v47 = v47.ConvertToRGB32FromProps(interlaced=false)
return v47

