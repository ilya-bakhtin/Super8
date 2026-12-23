import("..\..\common.avs")
global s8_clip = "v411"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v411 = LSMASHVideoSource(dst_dir + "v411m.mp4")
v411 = v411.ConvertToRGB32FromProps(interlaced=false)
return v411

