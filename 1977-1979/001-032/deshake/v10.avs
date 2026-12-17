import("..\..\common.avs")
global s8_clip = "v10"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v10 = LSMASHVideoSource(dst_dir + "v10m.mp4")
v10 = v10.ConvertToRGB32FromProps(interlaced=false)
return v10

