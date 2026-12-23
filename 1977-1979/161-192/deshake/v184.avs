import("..\..\common.avs")
global s8_clip = "v184"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v184 = LSMASHVideoSource(dst_dir + "v184m.mp4")
v184 = v184.ConvertToRGB32FromProps(interlaced=false)
return v184

