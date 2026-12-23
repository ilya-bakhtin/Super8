import("..\..\common.avs")
global s8_clip = "v392"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v392 = LSMASHVideoSource(dst_dir + "v392m.mp4")
v392 = v392.ConvertToRGB32FromProps(interlaced=false)
return v392

