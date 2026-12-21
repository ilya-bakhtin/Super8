import("..\..\common.avs")
global s8_clip = "v124"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v124 = LSMASHVideoSource(dst_dir + "v124m.mp4")
v124 = v124.ConvertToRGB32FromProps(interlaced=false)
return v124

