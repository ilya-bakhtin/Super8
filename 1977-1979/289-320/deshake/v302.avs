import("..\..\common.avs")
global s8_clip = "v302"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v302 = LSMASHVideoSource(dst_dir + "v302m.mp4")
v302 = v302.ConvertToRGB32FromProps(interlaced=false)
return v302

