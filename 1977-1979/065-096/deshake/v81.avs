import("..\..\common.avs")
global s8_clip = "v81"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v81 = LSMASHVideoSource(dst_dir + "v81m.mp4")
v81 = v81.ConvertToRGB32FromProps(interlaced=false)
return v81

