import("..\..\common.avs")
global s8_clip = "v385"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v385 = LSMASHVideoSource(dst_dir + "v385m.mp4")
v385 = v385.ConvertToRGB32FromProps(interlaced=false)
return v385

