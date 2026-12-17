import("..\..\common.avs")
global s8_clip = "v20"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v20 = LSMASHVideoSource(dst_dir + "v20m.mp4")
v20 = v20.ConvertToRGB32FromProps(interlaced=false)
return v20

