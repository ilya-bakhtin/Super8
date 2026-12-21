import("..\..\common.avs")
global s8_clip = "v54"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v54 = LSMASHVideoSource(dst_dir + "v54m.mp4")
v54 = v54.ConvertToRGB32FromProps(interlaced=false)
return v54

