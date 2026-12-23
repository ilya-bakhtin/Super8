import("..\..\common.avs")
global s8_clip = "v198"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v198 = LSMASHVideoSource(dst_dir + "v198m.mp4")
v198 = v198.ConvertToRGB32FromProps(interlaced=false)
return v198

