import("..\..\common.avs")
global s8_clip = "v53"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v53 = LSMASHVideoSource(dst_dir + "v53m.mp4")
v53 = v53.ConvertToRGB32FromProps(interlaced=false)
return v53

