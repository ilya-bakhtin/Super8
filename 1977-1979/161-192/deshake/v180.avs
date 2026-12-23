import("..\..\common.avs")
global s8_clip = "v180"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v180 = LSMASHVideoSource(dst_dir + "v180m.mp4")
v180 = v180.ConvertToRGB32FromProps(interlaced=false)
return v180

