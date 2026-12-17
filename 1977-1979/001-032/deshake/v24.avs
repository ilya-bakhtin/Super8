import("..\..\common.avs")
global s8_clip = "v24"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v24 = LSMASHVideoSource(dst_dir + "v24m.mp4")
v24 = v24.ConvertToRGB32FromProps(interlaced=false)
return v24

