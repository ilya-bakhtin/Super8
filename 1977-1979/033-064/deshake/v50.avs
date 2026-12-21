import("..\..\common.avs")
global s8_clip = "v50"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v50 = LSMASHVideoSource(dst_dir + "v50m.mp4")
v50 = v50.ConvertToRGB32FromProps(interlaced=false)
return v50

