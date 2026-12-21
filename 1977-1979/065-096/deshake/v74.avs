import("..\..\common.avs")
global s8_clip = "v74"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v74 = LSMASHVideoSource(dst_dir + "v74m.mp4")
v74 = v74.ConvertToRGB32FromProps(interlaced=false)
return v74

