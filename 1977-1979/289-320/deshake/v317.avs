import("..\..\common.avs")
global s8_clip = "v317"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v317 = LSMASHVideoSource(dst_dir + "v317m.mp4")
v317 = v317.ConvertToRGB32FromProps(interlaced=false)
return v317

