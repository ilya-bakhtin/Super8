import("..\..\common.avs")
global s8_clip = "v401"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v401 = LSMASHVideoSource(dst_dir + "v401m.mp4")
v401 = v401.ConvertToRGB32FromProps(interlaced=false)
return v401

