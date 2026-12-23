import("..\..\common.avs")
global s8_clip = "v393"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v393 = LSMASHVideoSource(dst_dir + "v393m.mp4")
v393 = v393.ConvertToRGB32FromProps(interlaced=false)
return v393

