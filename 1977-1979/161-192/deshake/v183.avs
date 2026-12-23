import("..\..\common.avs")
global s8_clip = "v183"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v183 = LSMASHVideoSource(dst_dir + "v183m.mp4")
v183 = v183.ConvertToRGB32FromProps(interlaced=false)
return v183

