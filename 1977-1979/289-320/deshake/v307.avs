import("..\..\common.avs")
global s8_clip = "v307"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v307 = LSMASHVideoSource(dst_dir + "v307m.mp4")
v307 = v307.ConvertToRGB32FromProps(interlaced=false)
return v307

