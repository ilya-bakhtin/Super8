import("..\..\common.avs")
global s8_clip = "v258"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v258 = LSMASHVideoSource(dst_dir + "v258m.mp4")
v258 = v258.ConvertToRGB32FromProps(interlaced=false)
return v258

