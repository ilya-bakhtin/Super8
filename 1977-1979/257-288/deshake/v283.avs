import("..\..\common.avs")
global s8_clip = "v283"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v283 = LSMASHVideoSource(dst_dir + "v283m.mp4")
v283 = v283.ConvertToRGB32FromProps(interlaced=false)
return v283

