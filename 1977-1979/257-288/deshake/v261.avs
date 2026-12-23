import("..\..\common.avs")
global s8_clip = "v261"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v261 = LSMASHVideoSource(dst_dir + "v261m.mp4")
v261 = v261.ConvertToRGB32FromProps(interlaced=false)
return v261

