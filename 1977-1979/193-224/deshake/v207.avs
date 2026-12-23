import("..\..\common.avs")
global s8_clip = "v207"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v207 = LSMASHVideoSource(dst_dir + "v207m.mp4")
v207 = v207.ConvertToRGB32FromProps(interlaced=false)
return v207

