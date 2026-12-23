import("..\..\common.avs")
global s8_clip = "v337"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v337 = LSMASHVideoSource(dst_dir + "v337m.mp4")
v337 = v337.ConvertToRGB32FromProps(interlaced=false)
return v337

