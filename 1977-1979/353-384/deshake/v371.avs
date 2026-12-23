import("..\..\common.avs")
global s8_clip = "v371"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v371 = LSMASHVideoSource(dst_dir + "v371m.mp4")
v371 = v371.ConvertToRGB32FromProps(interlaced=false)
return v371

