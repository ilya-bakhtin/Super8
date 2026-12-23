import("..\..\common.avs")
global s8_clip = "v310"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v310 = LSMASHVideoSource(dst_dir + "v310m.mp4")
v310 = v310.ConvertToRGB32FromProps(interlaced=false)
return v310

