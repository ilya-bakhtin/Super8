import("..\..\common.avs")
global s8_clip = "v78"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v78 = LSMASHVideoSource(dst_dir + "v78m.mp4")
v78 = v78.ConvertToRGB32FromProps(interlaced=false)
return v78

