import("..\1977-1979.avs")
v110 = LSMASHVideoSource(dst_dir + "v110f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v110o = v110
v110 = v110.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.3 / G0^ 1.0 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v110i = v110
v110 = v110.s8_exprF(ex_y)
v110 = v110.s8_autoLevelsF(filterRadius=9, ignore_low=0, ignore_high=0.009)    # low end stays at 16, as in 8 bit
#v110a = v110i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
v110 = v110i
#return v110i.interleave(v110).hist_levels.prefetch
v110 = v110.adjustSize
v110 = v110.s8_toYV24      # 8 bit, ordered dither
v110 = v110.assumeFPS(18)
v110 = v110.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v110.prefetch
#adjustframerate
