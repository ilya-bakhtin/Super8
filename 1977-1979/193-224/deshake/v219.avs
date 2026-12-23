import("..\..\common.avs")
global s8_clip = "v219"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v219 = LSMASHVideoSource(dst_dir + "v219m.mp4")
v219 = v219.ConvertToRGB32FromProps(interlaced=false)
return v219

