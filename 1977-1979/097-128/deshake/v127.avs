import("..\..\common.avs")
global s8_clip = "v127"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v127 = LSMASHVideoSource(dst_dir + "v127m.mp4")
v127 = v127.ConvertToRGB32FromProps(interlaced=false)
return v127

