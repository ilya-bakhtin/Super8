import("..\..\common.avs")
global s8_clip = "v386"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v386 = LSMASHVideoSource(dst_dir + "v386m.mp4")
v386 = v386.ConvertToRGB32FromProps(interlaced=false)
return v386

