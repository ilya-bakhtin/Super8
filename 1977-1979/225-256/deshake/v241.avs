import("..\..\common.avs")
global s8_clip = "v241"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v241 = LSMASHVideoSource(dst_dir + "v241m.mp4")
v241 = v241.ConvertToRGB32FromProps(interlaced=false)
return v241

