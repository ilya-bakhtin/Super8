import("..\..\common.avs")
global s8_clip = "v246"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v246 = LSMASHVideoSource(dst_dir + "v246m.mp4")
v246 = v246.ConvertToRGB32FromProps(interlaced=false)
return v246

