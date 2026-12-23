import("..\..\common.avs")
global s8_clip = "v394"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v394 = LSMASHVideoSource(dst_dir + "v394m.mp4")
v394 = v394.ConvertToRGB32FromProps(interlaced=false)
return v394

