import("..\..\common.avs")
global s8_clip = "v34"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v34 = LSMASHVideoSource(dst_dir + "v34m.mp4")
v34 = v34.ConvertToRGB32FromProps(interlaced=false)
return v34

