import("..\..\common.avs")
global s8_clip = "v353"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v353 = LSMASHVideoSource(dst_dir + "v353m.mp4")
v353 = v353.ConvertToRGB32FromProps(interlaced=false)
return v353

