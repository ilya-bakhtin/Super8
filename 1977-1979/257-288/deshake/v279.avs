import("..\..\common.avs")
global s8_clip = "v279"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v279 = LSMASHVideoSource(dst_dir + "v279m.mp4")
v279 = v279.ConvertToRGB32FromProps(interlaced=false)
return v279

