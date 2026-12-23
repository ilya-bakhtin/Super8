import("..\..\common.avs")
global s8_clip = "v249"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v249 = LSMASHVideoSource(dst_dir + "v249m.mp4")
v249 = v249.ConvertToRGB32FromProps(interlaced=false)
return v249

