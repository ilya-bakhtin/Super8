import("..\..\common.avs")
global s8_clip = "v38"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v38 = LSMASHVideoSource(dst_dir + "v38m.mp4")
v38 = v38.ConvertToRGB32FromProps(interlaced=false)
return v38

