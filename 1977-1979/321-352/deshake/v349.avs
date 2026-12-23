import("..\..\common.avs")
global s8_clip = "v349"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v349 = LSMASHVideoSource(dst_dir + "v349m.mp4")
v349 = v349.ConvertToRGB32FromProps(interlaced=false)
return v349

