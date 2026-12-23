import("..\..\common.avs")
global s8_clip = "v326"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v326 = LSMASHVideoSource(dst_dir + "v326m.mp4")
v326 = v326.ConvertToRGB32FromProps(interlaced=false)
return v326

