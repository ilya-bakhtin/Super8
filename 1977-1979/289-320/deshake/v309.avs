import("..\..\common.avs")
global s8_clip = "v309"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v309 = LSMASHVideoSource(dst_dir + "v309m.mp4")
v309 = v309.ConvertToRGB32FromProps(interlaced=false)
return v309

