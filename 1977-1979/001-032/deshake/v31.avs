import("..\..\common.avs")
global s8_clip = "v31"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v31 = LSMASHVideoSource(dst_dir + "v31m.mp4")
v31 = v31.ConvertToRGB32FromProps(interlaced=false)
return v31

