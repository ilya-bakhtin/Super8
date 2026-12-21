import("..\..\common.avs")
global s8_clip = "v103"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v103 = LSMASHVideoSource(dst_dir + "v103m.mp4")
v103 = v103.ConvertToRGB32FromProps(interlaced=false)
return v103

