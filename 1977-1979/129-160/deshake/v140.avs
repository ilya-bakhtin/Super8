import("..\..\common.avs")
global s8_clip = "v140"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v140 = LSMASHVideoSource(dst_dir + "v140m.mp4")
v140 = v140.ConvertToRGB32FromProps(interlaced=false)
return v140

