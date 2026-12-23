import("..\..\common.avs")
global s8_clip = "v254"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v254 = LSMASHVideoSource(dst_dir + "v254m.mp4")
v254 = v254.ConvertToRGB32FromProps(interlaced=false)
return v254

