import("..\..\common.avs")
global s8_clip = "v239"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v239 = LSMASHVideoSource(dst_dir + "v239m.mp4")
v239 = v239.ConvertToRGB32FromProps(interlaced=false)
return v239

