import("..\..\common.avs")
global s8_clip = "v200"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v200 = LSMASHVideoSource(dst_dir + "v200m.mp4")
v200 = v200.ConvertToRGB32FromProps(interlaced=false)
return v200

