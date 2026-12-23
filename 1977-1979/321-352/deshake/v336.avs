import("..\..\common.avs")
global s8_clip = "v336"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v336 = LSMASHVideoSource(dst_dir + "v336m.mp4")
v336 = v336.ConvertToRGB32FromProps(interlaced=false)
return v336

