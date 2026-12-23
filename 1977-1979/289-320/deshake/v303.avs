import("..\..\common.avs")
global s8_clip = "v303"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v303 = LSMASHVideoSource(dst_dir + "v303m.mp4")
v303 = v303.ConvertToRGB32FromProps(interlaced=false)
return v303

