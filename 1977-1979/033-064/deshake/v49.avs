import("..\..\common.avs")
global s8_clip = "v49"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v49 = LSMASHVideoSource(dst_dir + "v49m.mp4")
v49 = v49.ConvertToRGB32FromProps(interlaced=false)
return v49

