import("..\..\common.avs")
global s8_clip = "v380"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v380 = LSMASHVideoSource(dst_dir + "v380m.mp4")
v380 = v380.ConvertToRGB32FromProps(interlaced=false)
return v380

