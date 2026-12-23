import("..\1977-1979.avs")
v154 = LSMASHVideoSource(dst_dir + "v154f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v154o = v154
v154 = v154.AdjustColorF(ou = +2, ov = +2, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.9, gam_mac=true, b_expr=b_ex)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v154i = v154
v154 = v154.s8_exprCF(ex_y, ex_u, ex_v)
# scenes as AutoLevels' scene detection made them in 2025 (debug = true; the 8-bit split gives the identical output): 0-1 | 2-30 | 31
v154 = v154.trim(0, -2).s8_autoLevelsCF(filterRadius=9, ignore_low=0.003, ignore_high=0.0003) +\
       v154.trim(2, -29).s8_autoLevelsCF(filterRadius=9, ignore_low=0.003, ignore_high=0.0003) +\
       v154.trim(31, 0).s8_autoLevelsCF(filterRadius=9, ignore_low=0.003, ignore_high=0.0003)
#v154a = v154i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v154i.interleave(v154).hist_levels.prefetch
v154 = v154.adjustSize
v154 = v154.assumeFPS(18)
v154 = v154.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v154 = v154.s8_toYUV8      # 8 bit, ordered dither
v154 = v154.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v154.prefetch
#adjustframerate
