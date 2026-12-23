import("..\..\common.avs")
global s8_clip = "v146"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v146 = LSMASHVideoSource(dst_dir + "v146m.mp4")
v146 = v146.ConvertToRGB32FromProps(interlaced=false)
return v146

