import("..\..\common.avs")
global s8_clip = "v105"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v105 = LSMASHVideoSource(dst_dir + "v105m.mp4")
v105 = v105.ConvertToRGB32FromProps(interlaced=false)
return v105

