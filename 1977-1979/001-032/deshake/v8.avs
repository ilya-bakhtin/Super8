import("..\..\common.avs")
import("..\1977-1979.avs")
#v8 = LSMASHVideoSource(dst_dir + "v8m.mp4")
v8 = v8.ConvertToRGB32FromProps(interlaced=false)
return v8

