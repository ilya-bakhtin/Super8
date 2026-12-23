import("..\..\common.avs")
global s8_clip = "v404"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v404 = LSMASHVideoSource(dst_dir + "v404m.mp4")
v404 = v404.ConvertToRGB32FromProps(interlaced=false)
return v404

