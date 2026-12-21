import("..\..\common.avs")
global s8_clip = "v109"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v109 = LSMASHVideoSource(dst_dir + "v109m.mp4")
v109 = v109.ConvertToRGB32FromProps(interlaced=false)
return v109

