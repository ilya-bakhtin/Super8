import("..\1977-1979.avs")
v351 = LSMASHVideoSource(dst_dir + "v351f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v351o = v351
v351 = v351.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003, head = 1)    # start-frame fix (2026-12-25): frames before 1 take frame 1's points
ex_pfx = "0.2 P0^ 0.9 P1^ 1. 1.95 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - 128. / * 1.5 / 128. * 128. + gy^ V 0.03 > gy y ?"
ex_v = "z" #ex_uv + "z 128. - 128. / * 1.5 / 128. * 128. + gz^ V 0.03 > gz z ?"
v351i = v351
v351 = v351.s8_exprF(ex_y)
#v351 = v351.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v351a = v351i.autolevels(filterRadius=0, minRng=0, ignore_low=0.093, ignore_high=0.003, gamma=1.3)
#return v351i.interleave(v351).hist_levels.prefetch
v351 = v351.adjustSize
v351 = v351.s8_toYV24      # 8 bit, ordered dither
v351 = v351.assumeFPS(18)
v351 = v351.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v351.prefetch
#adjustframerate
