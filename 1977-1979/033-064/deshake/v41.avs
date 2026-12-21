import("..\..\common.avs")
global s8_clip = "v41"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v41 = LSMASHVideoSource(dst_dir + "v41m.mp4")
v41 = v41.ConvertToRGB32FromProps(interlaced=false)
return v41

