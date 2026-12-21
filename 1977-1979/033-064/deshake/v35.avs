import("..\..\common.avs")
global s8_clip = "v35"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v35 = LSMASHVideoSource(dst_dir + "v35m.mp4")
v35 = v35.ConvertToRGB32FromProps(interlaced=false)
return v35

