import("..\1977-1979.avs")
v134 = LSMASHVideoSource(dst_dir + "v134f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
#v134 = v134.autolevels(input_low = 0, output_low = 0, input_high = 255, output_high = 235, autolevel = false, filterRadius = 0, minRng = 0)
b_ex = undefined
v134o = v134
#return v134.histogram.prefetch
v134 = v134.AdjustColorF(head = 2, ou = +12, ov = -4, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.7, gam_mac=true, b_expr=b_ex)#,\
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v134i = v134
v134 = v134.s8_exprCF(ex_y, ex_u, ex_v)
v134 = v134.s8_autoLevelsCF(head = 2, filterRadius=9, ignore_low=0.009, ignore_high=0.0003)    # start-frame fix (2026-12-26): GamMac (head in AdjustColorF) and the levels of frames before 2 come from frame 2
#v134a = v134i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
v134 = v134.s8_offsetUVF(off_u = -2, off_v = -2)
#return v134i.interleave(v134).hist_levels.prefetch
v134 = v134.adjustSize
v134 = v134.assumeFPS(18)
v134 = v134.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v134 = v134.s8_toYUV8      # 8 bit, ordered dither
v134 = v134.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v134.prefetch
#adjustframerate
