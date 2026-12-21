import("..\..\common.avs")
global s8_clip = "v75"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v75 = LSMASHVideoSource(dst_dir + "v75m.mp4")
v75 = v75.ConvertToRGB32FromProps(interlaced=false)
return v75

