import("..\..\common.avs")
global s8_clip = "v48"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v48 = LSMASHVideoSource(dst_dir + "v48m.mp4")
v48 = v48.ConvertToRGB32FromProps(interlaced=false)
return v48

