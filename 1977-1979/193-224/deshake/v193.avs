import("..\..\common.avs")
global s8_clip = "v193"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v193 = LSMASHVideoSource(dst_dir + "v193m.mp4")
v193 = v193.ConvertToRGB32FromProps(interlaced=false)
return v193

