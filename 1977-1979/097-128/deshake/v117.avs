import("..\..\common.avs")
global s8_clip = "v117"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v117 = LSMASHVideoSource(dst_dir + "v117m.mp4")
v117 = v117.ConvertToRGB32FromProps(interlaced=false)
return v117

