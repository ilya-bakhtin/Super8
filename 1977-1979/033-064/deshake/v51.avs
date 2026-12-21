import("..\..\common.avs")
global s8_clip = "v51"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v51 = LSMASHVideoSource(dst_dir + "v51m.mp4")
v51 = v51.ConvertToRGB32FromProps(interlaced=false)
return v51

