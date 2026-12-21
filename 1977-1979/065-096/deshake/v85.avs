import("..\..\common.avs")
global s8_clip = "v85"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v85 = LSMASHVideoSource(dst_dir + "v85m.mp4")
v85 = v85.ConvertToRGB32FromProps(interlaced=false)
return v85

