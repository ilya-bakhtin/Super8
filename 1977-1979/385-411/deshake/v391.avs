import("..\..\common.avs")
global s8_clip = "v391"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v391 = LSMASHVideoSource(dst_dir + "v391m.mp4")
v391 = v391.ConvertToRGB32FromProps(interlaced=false)
return v391

