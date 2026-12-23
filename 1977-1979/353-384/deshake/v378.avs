import("..\..\common.avs")
global s8_clip = "v378"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v378 = LSMASHVideoSource(dst_dir + "v378m.mp4")
v378 = v378.ConvertToRGB32FromProps(interlaced=false)
return v378

