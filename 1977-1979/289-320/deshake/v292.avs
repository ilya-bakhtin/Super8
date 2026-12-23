import("..\..\common.avs")
global s8_clip = "v292"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v292 = LSMASHVideoSource(dst_dir + "v292m.mp4")
v292 = v292.ConvertToRGB32FromProps(interlaced=false)
return v292

