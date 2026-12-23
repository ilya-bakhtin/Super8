import("..\..\common.avs")
global s8_clip = "v172"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v172 = LSMASHVideoSource(dst_dir + "v172m.mp4")
v172 = v172.ConvertToRGB32FromProps(interlaced=false)
return v172

