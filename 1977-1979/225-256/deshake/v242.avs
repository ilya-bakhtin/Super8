import("..\..\common.avs")
global s8_clip = "v242"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v242 = LSMASHVideoSource(dst_dir + "v242m.mp4")
v242 = v242.ConvertToRGB32FromProps(interlaced=false)
return v242

