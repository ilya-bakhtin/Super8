import("..\..\common.avs")
global s8_clip = "v170"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v170 = LSMASHVideoSource(dst_dir + "v170m.mp4")
v170 = v170.ConvertToRGB32FromProps(interlaced=false)
return v170

