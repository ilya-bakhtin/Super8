import("..\..\common.avs")
global s8_clip = "v30"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v30 = LSMASHVideoSource(dst_dir + "v30m.mp4")
v30 = v30.ConvertToRGB32FromProps(interlaced=false)
return v30

