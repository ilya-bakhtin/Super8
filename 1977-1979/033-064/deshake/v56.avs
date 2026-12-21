import("..\..\common.avs")
global s8_clip = "v56"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v56 = LSMASHVideoSource(dst_dir + "v56m.mp4")
v56 = v56.ConvertToRGB32FromProps(interlaced=false)
return v56

