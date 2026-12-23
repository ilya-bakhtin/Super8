import("..\..\common.avs")
global s8_clip = "v248"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v248 = LSMASHVideoSource(dst_dir + "v248m.mp4")
v248 = v248.ConvertToRGB32FromProps(interlaced=false)
return v248

