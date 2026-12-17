import("..\..\common.avs")
global s8_clip = "v11"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v11 = LSMASHVideoSource(dst_dir + "v11m.mp4")
v11 = v11.ConvertToRGB32FromProps(interlaced=false)
return v11

