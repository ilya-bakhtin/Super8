import("..\..\common.avs")
global s8_clip = "v162"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v162 = LSMASHVideoSource(dst_dir + "v162m.mp4")
v162 = v162.ConvertToRGB32FromProps(interlaced=false)
return v162

