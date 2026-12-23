import("..\..\common.avs")
global s8_clip = "v390"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v390 = LSMASHVideoSource(dst_dir + "v390m.mp4")
v390 = v390.ConvertToRGB32FromProps(interlaced=false)
return v390

