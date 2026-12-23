import("..\..\common.avs")
global s8_clip = "v260"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v260 = LSMASHVideoSource(dst_dir + "v260m.mp4")
v260 = v260.ConvertToRGB32FromProps(interlaced=false)
return v260

