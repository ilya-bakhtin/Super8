import("..\..\common.avs")
global s8_clip = "v76"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v76 = LSMASHVideoSource(dst_dir + "v76m.mp4")
v76 = v76.ConvertToRGB32FromProps(interlaced=false)
return v76

