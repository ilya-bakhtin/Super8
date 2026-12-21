import("..\..\common.avs")
global s8_clip = "v60"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v60 = LSMASHVideoSource(dst_dir + "v60m.mp4")
v60 = v60.ConvertToRGB32FromProps(interlaced=false)
return v60

