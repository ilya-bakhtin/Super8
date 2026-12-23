import("..\..\common.avs")
global s8_clip = "v259"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v259 = LSMASHVideoSource(dst_dir + "v259m.mp4")
v259 = v259.ConvertToRGB32FromProps(interlaced=false)
return v259

