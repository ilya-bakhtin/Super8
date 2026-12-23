import("..\..\common.avs")
global s8_clip = "v398"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v398 = LSMASHVideoSource(dst_dir + "v398m.mp4")
v398 = v398.ConvertToRGB32FromProps(interlaced=false)
return v398

