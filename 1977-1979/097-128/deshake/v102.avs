import("..\..\common.avs")
global s8_clip = "v102"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v102 = LSMASHVideoSource(dst_dir + "v102m.mp4")
v102 = v102.ConvertToRGB32FromProps(interlaced=false)
return v102

