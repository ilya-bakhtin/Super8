import("..\..\common.avs")
global s8_clip = "v164"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v164 = LSMASHVideoSource(dst_dir + "v164m.mp4")
v164 = v164.ConvertToRGB32FromProps(interlaced=false)
return v164

