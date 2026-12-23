import("..\..\common.avs")
global s8_clip = "v293"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v293 = LSMASHVideoSource(dst_dir + "v293m.mp4")
v293 = v293.ConvertToRGB32FromProps(interlaced=false)
return v293

