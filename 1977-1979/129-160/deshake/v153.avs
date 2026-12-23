import("..\..\common.avs")
global s8_clip = "v153"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v153 = LSMASHVideoSource(dst_dir + "v153m.mp4")
v153 = v153.ConvertToRGB32FromProps(interlaced=false)
return v153

