import("..\1977-1979.avs")
v397 = LSMASHVideoSource(dst_dir + "v397f.mp4").ConvertToYV24()
b_ex = undefined
v397o = v397
v397 = v397.extractY.autoLevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003).convertToYV24
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V / "
ex_u = "y" #ex_uv + "y 128. - 128. / * 1.5 / 128. * 128. + gy^ V 0.03 > gy y ?"
ex_v = "z" #ex_uv + "z 128. - 128. / * 1.5 / 128. * 128. + gz^ V 0.03 > gz z ?"
v397i = v397
v397 = expr(v397.extractY, v397.extractU, v397.extractV, ex_y, ex_u, ex_v, format = "YUV444P8")
v397 = v397.autolevels(filterRadius=9, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.)
v397a = v397i.autolevels(filterRadius=0, minRng=0, ignore_low=0.093, ignore_high=0.003, gamma=1.3)
#return v397i.interleave(v397).hist_levels.prefetch
v397 = v397.adjustSize
v397 = v397.assumeFPS(18)
v397 = v397.add_blank_audio
return v397.prefetch
#adjustframerate
