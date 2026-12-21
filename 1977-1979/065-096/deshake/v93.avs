import("..\..\common.avs")
global s8_clip = "v93"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v93 = LSMASHVideoSource(dst_dir + "v93m.mp4")
v93 = v93.ConvertToRGB32FromProps(interlaced=false)
return v93

