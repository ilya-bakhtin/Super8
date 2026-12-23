import("..\..\common.avs")
global s8_clip = "v144"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v144 = LSMASHVideoSource(dst_dir + "v144m.mp4")
v144 = v144.ConvertToRGB32FromProps(interlaced=false)
return v144

