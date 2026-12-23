import("..\..\common.avs")
global s8_clip = "v330"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v330 = LSMASHVideoSource(dst_dir + "v330m.mp4")
v330 = v330.ConvertToRGB32FromProps(interlaced=false)
return v330

