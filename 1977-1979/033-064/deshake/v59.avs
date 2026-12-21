import("..\..\common.avs")
global s8_clip = "v59"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v59 = LSMASHVideoSource(dst_dir + "v59m.mp4")
v59 = v59.ConvertToRGB32FromProps(interlaced=false)
return v59

