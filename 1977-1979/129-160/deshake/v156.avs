import("..\..\common.avs")
global s8_clip = "v156"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v156 = LSMASHVideoSource(dst_dir + "v156m.mp4")
v156 = v156.ConvertToRGB32FromProps(interlaced=false)
return v156

