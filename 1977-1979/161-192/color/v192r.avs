import("..\1977-1979.avs")
v192 = LSMASHVideoSource(dst_dir + "v192f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
#v192 = v192.autolevels(input_low = 4, output_low = 0, input_high = 255, output_high = 251, autolevel = false, filterRadius = 0, minRng = 0)
b_ex = undefined
#b_ex = "z x 1.5 * > z y 1.5 * > & z x y + 2. / - 2. / z ?"
#add_width = 200
#v192 = v192.trim(105, -1).loop(v192.frameCount).crop(0, 0, -(v192.width - add_width), 0).stackHorizontal(v192)
#return v192.histogram.prefetch
v192o = v192
#v192 = v192.extractY.autoLevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003).convertToYV24
# JOB 28 B (2026-12-29, tests\2026-12-28-colour-batch): head 3: frames before 3 take the GamMac analysis of frame 3 (scene-split block: its s8_autoLevelsCF calls unchanged)
v192 = v192.AdjustColorF(head = 3, ou = +0, ov = +2, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.7, gam_mac=true, b_expr=b_ex)#,\
#                       bluePoints="0,0, 26,0, 40,7, 48,33, 66,57, 86,86, 107,107, 160,160, 160,160, 170,170, 180,180, 200,200, 220,220, 255,255",\
#                       redPoints="0,0, 26,0, 40,7, 48,33, 66,57, 86,86, 107,107, 160,160, 160,160, 170,170, 180,180, 200,200, 220,220, 255,255")
#return v192.hist_levels.prefetch
#v192 = v192.expr("x 16 - 220 / V@ 0.3 < V 0.4 ^ V 0.3 - 0.5 * 0.3 0.4 ^ + ? 220 * 16 +", "x", "x")
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 2.1 / G0^ 1.9 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
#                             V < P0 ? (V ^ G0) : (V > P1 ? (V ^ G1) : (V - P0) * D + P0)
#                     1     1 1     1      2      3      4      5   5     5 4 3     3    3
#v192 = expr(v192.extractY, v192.extractU, v192.extractV, "x 16 - 220 / V@ 0.3 < V 0.4 ^ V 0.3 - 0.5 * 0.3 0.4 ^ + ? 220 * 16 +", "y", "z", format = "YUV444P8")
v192i = v192
v192 = v192.s8_exprCF(ex_y, ex_u, ex_v)
# scenes as AutoLevels' scene detection made them in 2025 (debug = true; the 8-bit split gives the identical output): 0-24 | 25-35 | 36-57
v192 = v192.trim(0, -25).s8_autoLevelsCF(filterRadius=9, ignore_low=0.003, ignore_high=0.0003) +\
       v192.trim(25, -11).s8_autoLevelsCF(filterRadius=9, ignore_low=0.003, ignore_high=0.0003) +\
       v192.trim(36, 0).s8_autoLevelsCF(filterRadius=9, ignore_low=0.003, ignore_high=0.0003)
#v192a = v192i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#v192 = v192.crop(add_width, 0, 0, 0)
#v192i = v192i.crop(add_width, 0, 0, 0)
#v192a = v192a.crop(add_width, 0, 0, 0)
#v192 = v192.autolevels(filterRadius=0, minRng=0, output_low = 8, output_high = 250, input_low = 0, input_high = 255, autolevel = false)
v192 = v192.s8_offsetUVF(off_u = -10, off_v = -0)
#v192 = v192i
#return v192i.interleave(v192).hist_levels.prefetch
v192 = v192.adjustSize
v192 = v192.assumeFPS(18)
v192 = v192.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v192 = v192.s8_toYUV8      # 8 bit, ordered dither
v192 = v192.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v192.prefetch
#adjustframerate
