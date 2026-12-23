import("..\..\common.avs")
global s8_clip = "v324"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v324 = LSMASHVideoSource(dst_dir + "v324m.mp4")
v324 = v324.ConvertToRGB32FromProps(interlaced=false)
return v324

