import("..\..\common.avs")
global s8_clip = "v160"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v160 = LSMASHVideoSource(dst_dir + "v160m.mp4")
v160 = v160.ConvertToRGB32FromProps(interlaced=false)
return v160

