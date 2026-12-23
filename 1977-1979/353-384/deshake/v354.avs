import("..\..\common.avs")
global s8_clip = "v354"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v354 = LSMASHVideoSource(dst_dir + "v354m.mp4")
v354 = v354.ConvertToRGB32FromProps(interlaced=false)
return v354

