import("..\..\common.avs")
global s8_clip = "v99"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v99 = LSMASHVideoSource(dst_dir + "v99m.mp4")
v99 = v99.ConvertToRGB32FromProps(interlaced=false)
return v99

