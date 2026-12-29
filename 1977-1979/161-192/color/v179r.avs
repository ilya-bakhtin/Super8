import("..\1977-1979.avs")
v179 = LSMASHVideoSource(dst_dir + "v179f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v179o = v179
# JOB 28 B (2026-12-29, tests\2026-12-28-colour-batch): head 5, tail 6: frames before 5 take the GamMac analysis and the stretch points of frame 5 / frames after 6 those of frame 6
v179 = v179.AdjustColorF(head = 5, tail = 6, ou = +2, ov = +2, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.9, gam_mac=true, b_expr=b_ex)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.9 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v179i = v179
v179 = v179.s8_exprCF(ex_y, ex_u, ex_v)
v179 = v179.s8_autoLevelsCF(head = 5, tail = 6, filterRadius=9, ignore_low=0.003, ignore_high=0.0003)
#v179a = v179i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
v179 = v179.s8_offsetUVF(off_u = -4, off_v = -4)
#return v179i.interleave(v179).hist_levels.prefetch
v179 = v179.adjustSize
v179 = v179.assumeFPS(18)
v179 = v179.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v179 = v179.s8_toYUV8      # 8 bit, ordered dither
v179 = v179.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v179.prefetch
#adjustframerate
