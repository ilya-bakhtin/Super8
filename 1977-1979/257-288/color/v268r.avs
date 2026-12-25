import("..\1977-1979.avs")
v268 = LSMASHVideoSource(dst_dir + "v268f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v268o = v268
v268 = v268.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003, head = 9)    # start-frame fix (2026-12-25): frames before 9 take frame 9's points
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v268i = v268
v268 = v268.s8_exprF(ex_y)
#v268 = v268.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v268a = v268i.autolevels(filterRadius=0, minRng=0, ignore_low=0.093, ignore_high=0.003, gamma=1.3)
#return v268i.interleave(v268).hist_levels.prefetch
v268 = v268.adjustSize
v268 = v268.s8_toYV24      # 8 bit, ordered dither
v268 = v268.assumeFPS(18)
v268 = v268.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v268.prefetch
#adjustframerate
