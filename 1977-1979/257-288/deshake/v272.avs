import("..\..\common.avs")
global s8_clip = "v272"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v272 = LSMASHVideoSource(dst_dir + "v272m.mp4")
v272 = v272.ConvertToRGB32FromProps(interlaced=false)
return v272

