import("..\..\common.avs")
global s8_clip = "v176"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v176 = LSMASHVideoSource(dst_dir + "v176m.mp4")
v176 = v176.ConvertToRGB32FromProps(interlaced=false)
return v176

