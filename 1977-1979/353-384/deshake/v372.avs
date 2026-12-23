import("..\..\common.avs")
global s8_clip = "v372"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v372 = LSMASHVideoSource(dst_dir + "v372m.mp4")
v372 = v372.ConvertToRGB32FromProps(interlaced=false)
return v372

