import("..\..\common.avs")
global s8_clip = "v69"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v69 = LSMASHVideoSource(dst_dir + "v69m.mp4")
v69 = v69.ConvertToRGB32FromProps(interlaced=false)
return v69

