import("..\..\common.avs")
global s8_clip = "v84"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v84 = LSMASHVideoSource(dst_dir + "v84m.mp4")
v84 = v84.ConvertToRGB32FromProps(interlaced=false)
return v84

