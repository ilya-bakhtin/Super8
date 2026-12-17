import("..\..\common.avs")
global s8_clip = "v21"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v21 = LSMASHVideoSource(dst_dir + "v21m.mp4")
v21 = v21.ConvertToRGB32FromProps(interlaced=false)
return v21

