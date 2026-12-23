import("..\..\common.avs")
global s8_clip = "v299"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v299 = LSMASHVideoSource(dst_dir + "v299m.mp4")
v299 = v299.ConvertToRGB32FromProps(interlaced=false)
return v299

