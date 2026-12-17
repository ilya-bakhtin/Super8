import("..\..\common.avs")
global s8_clip = "v25"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v25 = LSMASHVideoSource(dst_dir + "v25m.mp4")
v25 = v25.ConvertToRGB32FromProps(interlaced=false)
return v25

