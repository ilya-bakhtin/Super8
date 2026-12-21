import("..\..\common.avs")
global s8_clip = "v42"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v42 = LSMASHVideoSource(dst_dir + "v42m.mp4")
v42 = v42.ConvertToRGB32FromProps(interlaced=false)
return v42

