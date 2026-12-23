import("..\..\common.avs")
global s8_clip = "v211"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v211 = LSMASHVideoSource(dst_dir + "v211m.mp4")
v211 = v211.ConvertToRGB32FromProps(interlaced=false)
return v211

