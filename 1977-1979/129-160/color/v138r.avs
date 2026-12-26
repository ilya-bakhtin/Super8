import("..\1977-1979.avs")
v138 = LSMASHVideoSource(dst_dir + "v138f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v138o = v138
# start-frame fix (2026-12-26): GamMac (head in AdjustColorF) analyses frame 2 for the frames before it; the scene-split s8_autoLevelsCF calls below are unchanged
v138 = v138.AdjustColorF(head = 2, ou = +4, ov = -0, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.7, gam_mac=true, b_expr=b_ex)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v138i = v138
v138 = v138.s8_exprCF(ex_y, ex_u, ex_v)
# scenes as AutoLevels' scene detection made them in 2025 (debug = true; the 8-bit split gives the identical output): 0-2 | 3-60
v138 = v138.trim(0, -3).s8_autoLevelsCF(filterRadius=9, ignore_low=0.003, ignore_high=0.003) +\
       v138.trim(3, 0).s8_autoLevelsCF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)
#v138a = v138i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
v138 = v138.s8_offsetUVF(off_u = -2, off_v = -2)
#return v138i.interleave(v138).hist_levels.prefetch
v138 = v138.adjustSize
v138 = v138.assumeFPS(18)
v138 = v138.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v138 = v138.s8_toYUV8      # 8 bit, ordered dither
v138 = v138.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v138.prefetch
#adjustframerate
