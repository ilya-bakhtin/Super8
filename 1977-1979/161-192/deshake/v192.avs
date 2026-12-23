import("..\..\common.avs")
global s8_clip = "v192"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v192 = LSMASHVideoSource(dst_dir + "v192m.mp4")
v192 = v192.ConvertToRGB32FromProps(interlaced=false)
return v192

