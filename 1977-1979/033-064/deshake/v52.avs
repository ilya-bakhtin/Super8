import("..\..\common.avs")
global s8_clip = "v52"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v52 = LSMASHVideoSource(dst_dir + "v52m.mp4")
v52 = v52.ConvertToRGB32FromProps(interlaced=false)
return v52

