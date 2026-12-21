import("..\..\common.avs")
global s8_clip = "v89"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v89 = LSMASHVideoSource(dst_dir + "v89m.mp4")
v89 = v89.ConvertToRGB32FromProps(interlaced=false)
return v89

