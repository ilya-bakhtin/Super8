import("..\..\common.avs")
global s8_clip = "v80"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v80 = LSMASHVideoSource(dst_dir + "v80m.mp4")
v80 = v80.ConvertToRGB32FromProps(interlaced=false)
return v80

