import("..\..\common.avs")
global s8_clip = "v236"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v236 = LSMASHVideoSource(dst_dir + "v236m.mp4")
v236 = v236.ConvertToRGB32FromProps(interlaced=false)
return v236

