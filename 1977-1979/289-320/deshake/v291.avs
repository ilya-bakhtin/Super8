import("..\..\common.avs")
global s8_clip = "v291"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v291 = LSMASHVideoSource(dst_dir + "v291m.mp4")
v291 = v291.ConvertToRGB32FromProps(interlaced=false)
return v291

