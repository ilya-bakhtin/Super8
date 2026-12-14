import("..\..\common.avs")
import("..\1977-1979.avs")
#v400 = LSMASHVideoSource(dst_dir + "v400m.mp4")
v400 = v400.convertToRGB32(interlaced=false)
return v400

