import("..\..\common.avs")
global s8_clip = "v181"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v181 = LSMASHVideoSource(dst_dir + "v181m.mp4")
v181 = v181.ConvertToRGB32FromProps(interlaced=false)
return v181

