import("..\..\common.avs")
global s8_clip = "v263"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v263 = LSMASHVideoSource(dst_dir + "v263m.mp4")
v263 = v263.ConvertToRGB32FromProps(interlaced=false)
return v263

