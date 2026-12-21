import("..\..\common.avs")
global s8_clip = "v91"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v91 = LSMASHVideoSource(dst_dir + "v91m.mp4")
v91 = v91.ConvertToRGB32FromProps(interlaced=false)
return v91

