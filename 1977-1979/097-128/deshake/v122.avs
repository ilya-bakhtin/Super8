import("..\..\common.avs")
global s8_clip = "v122"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v122 = LSMASHVideoSource(dst_dir + "v122m.mp4")
v122 = v122.ConvertToRGB32FromProps(interlaced=false)
return v122

