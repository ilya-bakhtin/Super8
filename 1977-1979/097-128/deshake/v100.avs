import("..\..\common.avs")
global s8_clip = "v100"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v100 = LSMASHVideoSource(dst_dir + "v100m.mp4")
v100 = v100.ConvertToRGB32FromProps(interlaced=false)
return v100

