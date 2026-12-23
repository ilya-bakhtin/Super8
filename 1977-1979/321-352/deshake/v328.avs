import("..\..\common.avs")
global s8_clip = "v328"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v328 = LSMASHVideoSource(dst_dir + "v328m.mp4")
v328 = v328.ConvertToRGB32FromProps(interlaced=false)
return v328

