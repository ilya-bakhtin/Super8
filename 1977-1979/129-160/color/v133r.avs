import("..\1977-1979.avs")
v133 = LSMASHVideoSource(dst_dir + "v133f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v133o = v133
#return v133.histogram.prefetch
v133 = v133.AdjustColorF(head = 2, ou = +8, ov = -4, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.7, gam_mac=true, b_expr=b_ex)#,\
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v133i = v133
v133 = v133.s8_exprCF(ex_y, ex_u, ex_v)
v133 = v133.s8_autoLevelsCF(head = 2, filterRadius=9, ignore_low=0.009, ignore_high=0.0003)    # start-frame fix (2026-12-26): GamMac (head in AdjustColorF) and the levels of frames before 2 come from frame 2
#v133a = v133i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
v133 = v133.s8_offsetUVF(off_u = -2, off_v = -2)
#return v133.hist_levels.prefetch
#return v133i.interleave(v133).hist_levels.prefetch
v133 = v133.adjustSize
v133 = v133.assumeFPS(18)
v133 = v133.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v133 = v133.s8_toYUV8      # 8 bit, ordered dither
v133 = v133.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v133.prefetch
#adjustframerate
