import("..\..\common.avs")
global s8_clip = "v296"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v296 = LSMASHVideoSource(dst_dir + "v296m.mp4")
v296 = v296.ConvertToRGB32FromProps(interlaced=false)
return v296

