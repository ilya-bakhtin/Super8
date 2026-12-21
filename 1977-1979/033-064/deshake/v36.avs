import("..\..\common.avs")
global s8_clip = "v36"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v36 = LSMASHVideoSource(dst_dir + "v36m.mp4")
v36 = v36.ConvertToRGB32FromProps(interlaced=false)
return v36

