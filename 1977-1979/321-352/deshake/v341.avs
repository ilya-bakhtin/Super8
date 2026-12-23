import("..\..\common.avs")
global s8_clip = "v341"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v341 = LSMASHVideoSource(dst_dir + "v341m.mp4")
v341 = v341.ConvertToRGB32FromProps(interlaced=false)
return v341

