import("..\..\common.avs")
global s8_clip = "v369"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v369 = LSMASHVideoSource(dst_dir + "v369m.mp4")
v369 = v369.ConvertToRGB32FromProps(interlaced=false)
return v369

