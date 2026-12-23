import("..\..\common.avs")
global s8_clip = "v230"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v230 = LSMASHVideoSource(dst_dir + "v230m.mp4")
v230 = v230.ConvertToRGB32FromProps(interlaced=false)
return v230

