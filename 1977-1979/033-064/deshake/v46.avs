import("..\..\common.avs")
global s8_clip = "v46"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v46 = LSMASHVideoSource(dst_dir + "v46m.mp4")
v46 = v46.ConvertToRGB32FromProps(interlaced=false)
return v46

