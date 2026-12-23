import("..\..\common.avs")
global s8_clip = "v165"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v165 = LSMASHVideoSource(dst_dir + "v165m.mp4")
v165 = v165.ConvertToRGB32FromProps(interlaced=false)
return v165

