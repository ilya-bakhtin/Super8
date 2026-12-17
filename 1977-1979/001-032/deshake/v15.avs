import("..\..\common.avs")
global s8_clip = "v15"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v15 = LSMASHVideoSource(dst_dir + "v15m.mp4")
v15 = v15.ConvertToRGB32FromProps(interlaced=false)
return v15

