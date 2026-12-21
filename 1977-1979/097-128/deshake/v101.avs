import("..\..\common.avs")
global s8_clip = "v101"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v101 = LSMASHVideoSource(dst_dir + "v101m.mp4")
v101 = v101.ConvertToRGB32FromProps(interlaced=false)
return v101

