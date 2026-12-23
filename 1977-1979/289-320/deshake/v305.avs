import("..\..\common.avs")
global s8_clip = "v305"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v305 = LSMASHVideoSource(dst_dir + "v305m.mp4")
v305 = v305.ConvertToRGB32FromProps(interlaced=false)
return v305

