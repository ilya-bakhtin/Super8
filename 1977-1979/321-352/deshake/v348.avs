import("..\..\common.avs")
global s8_clip = "v348"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v348 = LSMASHVideoSource(dst_dir + "v348m.mp4")
v348 = v348.ConvertToRGB32FromProps(interlaced=false)
return v348

