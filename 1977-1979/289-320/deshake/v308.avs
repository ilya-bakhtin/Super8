import("..\..\common.avs")
global s8_clip = "v308"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v308 = LSMASHVideoSource(dst_dir + "v308m.mp4")
v308 = v308.ConvertToRGB32FromProps(interlaced=false)
return v308

