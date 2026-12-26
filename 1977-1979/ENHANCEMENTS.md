# 1977-1979: possible enhancements and open items

Found during the 2026 re-render (deblockJpeg, dust and scratch removal, 12-bit part 2, float colour stage, UnsharpMaskPreF).
Nothing here is applied yet unless an item says so. Pictures and data live in the tests folders on the NAS working folder
(`\\seiki5\n\Media\video\Super8\wrk\1977-1979\tests\...`).

Most scratch items change deshake part 1, so a fix means all four stages again for the clips it touches (laptop: about
8 s per frame for B&W, seiki15: about 11-12 s per frame for colour film). Collect the fixes and re-render the affected clips
once.

## Scratch and dust removal (`spots.avs`)

### 1. Colour film: scratch removal is weaker than on B&W (user, 2026-12-24)

Seen on the colour bundles (129+). Not analysed on real frames yet. Likely causes:

- **Chroma at half resolution** (user: the scanner's chroma has half the effective resolution; `deblockJpeg` treats it as
  4:2:0 in 8x8 blocks, 16x16 in the 4:4:4 file). A scratch's colour line is about twice as wide as its luma line, plus the
  upsampling lobes. But the chroma repair is laid out for full resolution:
  - the mask is the luma mask widened by 1 px (`deScratchMC`: `cmk`, `deScratchFilm`: `grow = 1`), so a colour fringe stays
    on both sides of a repaired line;
  - `scratchChromaFix` measures the line against reference bands 5-8 px left and right, which still lie inside the smeared
    chroma, so the profile comes out too weak.
  seiki15's "small dark bluish mark next to the repaired blob" (129-160 v137 frame 46, `tests\2026-12-23-render-129-160\check`)
  may be the same effect in `spotRemoveMC`.
- **Luma-only detection.** All three filters find lines in Y. An emulsion scratch on colour reversal film that removes only
  the top dye layer shows as a bluish / cyan line with little luma contrast, and is never a candidate.
- **The colour stage amplifies what remains** (GamMac, saturation). On B&W the colour stage drops the chroma.

Proposed:
- Test first: per-plane column line strength (Y, U, V), raw scan against `vNNNd.mp4`, on 129-160. Sort the remaining lines
  into missed in luma / colour-only / colour fringe beside a repair.
- Chroma repair at half size: average 2x2 (as `deblockJpegChroma`), reference bands 5-8 samples (10-16 px), mask = luma
  mask on the 2x2 grid widened by 1-2 samples; upsize only the correction and add it to the full-size plane.
- If colour-only scratches show up: chroma line strength as an extra candidate source, on the same grid.

Scope: the colour clips v132-v258 (all four stages).

### 2. v13: `deScratchFilm` takes the book spines for scratches (user, 2026-12-24)

`tests\2026-12-24-v13-shelf`: `masks.png` (overlays), `count.txt` (share of corrected pixels per frame), `var_*.txt`.

- From about frame 57 the bookshelf (raw x about 820-1300) loses its book spines and bottle edges: 4-10 % of the shelf
  pixels are "repaired" in frames 43, 57-61, 66-84 (and 104), about 0 elsewhere. The 2025 render had no such filter.
- Cause: in those frames the big model wing and the boy dominate the picture, and Deshaker's global motion follows them
  (rotation 0.3-0.7 deg per frame, zoom 0.989-1.008). The background shelf does not make that motion. The film-weave
  estimate (`DePanEstimate` on the line pattern) follows the strongest vertical lines, here the book spines. So the shelf
  counts as "fixed to the film, not where the scene is": a scratch.
- `deScratchMC` leaves the shelf alone.
- Stricter global settings do not separate the shelf from real scratches (frames 40-108, mean share corrected, shelf / rest
  of the frame): current 2.24 / 0.82 %, `tol = 4` 1.05 / 0.30, `pers = 5` 0.56 / 0.12, `pers = 6` 0.18 / 0.03.
- The motion logs do not predict it: dozens of clips have similar rotation and zoom runs. The user has seen it only in v13
  so far.

Proposed:
- v13 only: keep the raw picture in the shelf columns (x about 820-1300) for frames 40-105 in `001-032\deshake\v13-1.avs`
  (hand edit, like v9's thSAD). Real scratches crossing the shelf there stay.
- General fix, if more cases turn up: a local-motion veto in `deScratchFilm`. A line that is also found in a neighbour
  compensated with local MVTools vectors (from descratched frames, as in `deScratchMC`) belongs to the scene.

### 3. Still shots: scratches stay (v15, v16, v17; user, 2026-12-24)

`tests\2026-12-24-v13-shelf\right_v15.png`, `right_v17.png`: raw clip and `deScratchFilm`'s decisions for the right part of
the frame (green = corrected, yellow = dropped by the vertical vote, red = scene votes, blue = candidate without enough votes,
grey = no candidate).

- The lines on the right (in v17 also a long curved one) are candidates without votes. The camera hardly moves (|dx| median
  about 1.6 px per frame, mostly jitter). A scratch is fixed to the film, and so is a still scene, so neither moves relative
  to the other: `deScratchFilm` needs the scene to move under the line, `deScratchMC` needs the line to be missing in the
  neighbours. Working as designed ("static shots give no evidence"), but the scratches stay.
- v16 (15 frames, same set-up) not mapped, presumably the same.

Proposed:
- Hand-placed `deScratchBlock(x, w, y, h)` windows in the master over the visible lines, as the 033-128 masters already do for
  fixed defects. Line positions from the line pattern averaged over the shot. Note: `deScratchBlock` keeps only Y
  (`extractY`), fine for B&W; colour film would need a chroma-aware version.
- Alternative: accept vote-less candidates that are thin, straight and run nearly the full frame height for the whole shot.
  Risky (door frames, table legs, wall corners); needs a test on many still shots.

### 4. Dust left on edge frames

- 033-064 v57 frame 0: two black spots with a halo at r about (1390, 425) and (390, 110), on a thin vertical scratch line
  (`tests\2026-12-23-render-033-096`). Possibly the edge-frame gates.
- 033-064 v49 frame 0 is damaged; could be trimmed (changes the clip length and its pass-1 log).

### 5. 001-032 v31 and v1: buttons taken for bright dust (user, 2026-12-24; v31: probably not to be fixed)

- Bright buttons on the clothes are removed as bright specks. v31 is only 17 frames (`full.trim(2295, 2311)`).
- Probable cause: `spotRemoveMC` replaces a small speck that it cannot find in the motion-compensated neighbours. On a
  moving arm or coat the small buttons are not matched (fast motion, blur, occlusion), and the edge frames 0 and 16 have
  neighbours on one side only.
- Diagnostics: `tests\2026-12-24-v31-buttons` (`count.txt` = share of replaced pixels per frame, `sheet.avs` / `sheet.png`
  = show = 2 overlay of all 17 frames, red = replaced). The coat buttons are replaced in frames 3, 10 and 11 (the boy walks
  towards the camera, so they grow and move from frame to frame). Frame 0 (edge frame, 1.25 % replaced against 0.07-0.75 %
  elsewhere) also loses a band along the outline of the blurred arm and coat.
- **v1** (the same boy and coat; user 2026-12-24: buttons removed in some frames). `tests\2026-12-24-v1-buttons`:
  `sheet.png` (show = 2, every 6th frame), `bright.txt` (per frame the bright pieces removed from a dark surround),
  `crops.png` (d | after the dust filter, 1:1). Removed: frame 72 both buttons; 51, 70, 74, 76, 88 one of two or three;
  35 the highlight of a button. In the other frames the same buttons stay, so they blink.
- If it is fixed: a v31-only exclusion window in `001-032\deshake\v31-2.avs` (keep the `v31d.mp4` picture where the
  buttons are), or `spotRemoveMC` with a lower `maxr` / stricter `agree` for this clip. Only parts 2, colour and sharp
  would be re-rendered. A window doesn't suit v1 (the coat moves through the frame). A general guard instead: for a
  bright detection, look for a blob of similar size and brightness within about 20 px in both neighbours (not
  compensated). A button that moved finds one, a white speck doesn't. The same guard may help the ski poles (item 7,
  v75).

### 6. 033-064 v36: the white stripes on the tracksuit removed or blurred (user, 2026-12-24)

`tests\2026-12-24-v36-lines`: `stages.png` (2025 r | r | rc | f | d), `ab.png` (raw | after the scratch filters | + dust
filter | difference), `ov_film.png`, `count_film.txt` / `count_mc.txt`.
- `deScratchFilm` corrects 1-2.7 % of every frame, but the overlay shows mostly real full-height scratches (v36 has many).
  `deScratchMC` corrects little. Next to dark cloth both are small.
- In the close-ups the dust filter (`spotRemoveMC`) removes a bright piece of the sleeve (frame 33): the same as v31's
  buttons (item 5). Frames 10 and 55 keep their stripes through every stage.
- The stripes are faint and motion-blurred in the raw scan already; in frames 10 and 55 the 2025 and current r look
  alike. Other frames not compared yet.
- Fix, if any: as item 5 (keep the picture on the skier in this clip, or a stricter dust filter here).

### 7. Ski poles broken (v39, v40, v48, 065-096 v71, v75, 097-128 v100; user, 2026-12-24)

`tests\2026-12-24-v39-v48-poles\ov_v39.png`, `ov_v40.png`, `ov_v48.png` (raw clip; red = changed by part 1's scratch
filters, cyan = by the dust filter, > 6 levels).
- Part 1 replaces pole segments: v39 frames 22 (left pole) and 34 (right pole), v40 frame 14 (right pole), v48 frame 10
  (left pole). A pole is a thin, nearly vertical dark line that moves with the arm, not with the background, so it looks
  like a short scratch. Not yet separated which of `deScratchFilm` / `deScratchMC` does it (probably `deScratchMC`, the
  short-scratch filter).
- The dust filter also takes short pieces of a pole (v48 frames 10 and 42).
- **065-096 v71** (`cnt_v71.txt`, `ov_v71_all.png`, `zoom2_v71.png`, `split_v71.png`). In frames 8-14 the skier holds both
  poles straight up:
  - frame 10: `deScratchFilm` removes the pole. It lies on a real film scratch (x about 485, full height), and the scratch's
    repair takes the pole with it;
  - frame 12: `deScratchFilm` keeps both poles. `deScratchMC` removes the lower half of the left pole and thins the right one;
  - frame 16: the poles lean a little and stay. Frames 50-54 (poles under the arm, pointing back) are unharmed.
  - Also frame 50: the dust filter removes a long thin line behind the skier (a wire or rope) right of his head
    (`zoom_v71.png`).
  So both part 1 filters take poles: `deScratchMC` a free-standing vertical pole, `deScratchFilm` one that coincides with
  a scratch. v39 / v40 / v48 are not separated yet.
- **065-096 v75** (user: also "probably even thSAD 400 is big"; `tests\2026-12-24-v75-poles`: `overview.png`, `stages.png`,
  `sad.png` = d | + dust | f with thSAD 400 (the render) / 200 / 100 | SMDegrain 400 without the dust filter, 2x zoom):
  - part 1 leaves the poles alone here;
  - frame 40: the dust filter removes the lower half of a moving pole (dashes left). SMDegrain without the dust filter keeps
    the pole whole, only softer. The break is the same at thSAD 400, 200 and 100: the dust filter is the cause. In a
    motion-compensated dust filter, a fast thin object is missing from the compensated neighbours (the 16 px blocks follow
    the background), so it looks like dust;
  - frame 24 (the second skier's fast, motion-blurred pole): SMDegrain fades it. 400 almost removes it, 200 keeps a little
    more, 100 clearly more (and more grain). SMDegrain runs twice (part 2 and sharp, both 400), so the r loses more.
  - Options: a dust-filter guard against long thin detections (elongation or length limit, as `edsize`), and / or a lower
    thSAD in the ski clips (only parts 2, colour and sharp re-rendered). thSAD is a trade-off with grain; to be judged on a
    short A/B (e.g. v75 r with 200 in both passes).
  - **A/B with thSAD 300** in both passes (user 2026-12-24; seiki15, `tests\2026-12-24-v75-poles\sad300`: `v75r.mp4`,
    `compare.avs` = interleaved 400 / 300, `ab.png`, `grain.txt`): frame 40's pole comes out darker and more continuous (the
    break from the dust filter stays). Small dark things in the snow stay darker too. Frame 24's blurred pole is about the
    same. Fine detail (grain) +2.4 % (std of Y minus a 5x5 blur, per frame +1.4 to +4.0 %); mean difference 3.1 levels.
    Re-render cost per clip: parts 2, colour and sharp (v75: 6 min on seiki15).
    **User 2026-12-24: v75 takes 300.** `065-096\deshake\v75-2.avs` and `sharp\v75.avs` set to 300; the sad300 renders moved
    to the working folder, the 400 ones to `tests\2026-12-24-v75-poles\sad400\`. Other ski clips: not decided.
- **097-128 v100** (user, 2026-12-24): ski poles broken as well; not analysed yet (which filter, which frames).
- **SMDegrain's `dct=1` fades moving dark objects** (2026-12-25, `tests\2026-12-25-adjust\skier`, NOTES.md item 5). 033-064
  v60 156-158: the skier is dark in d, pale in f (p10 of his box 84 / 60 / 41 -> 94 / 72 / 59). Spot removal alone leaves him
  as he is; SMDegrain alone (thSAD 400, `dct=1`, as in part 2) reproduces f. `dct=0` at 400 keeps him (90 / 61 / 40), so does
  `dct=1` at 200 (92 / 64 / 44); `dct=0` at 200 equals d. Also 065-096 v76 5-6 (a ghosted head). Probably part of the faded
  poles. Part 2 and sharp have used `dct=1` since the first 001-032 templates. The grain removal of the variants is not
  compared yet: an A/B on static and moving scenes before any change.
- Fix ideas: a shape test (a scratch is long, straight and keeps its x from frame to frame; a pole segment is part of a
  longer line that continues above and below the repair), or a local-motion veto as in item 2. Any fix changes part 1:
  all four stages for the ski clips. A pole on top of a real scratch (v71 frame 10) is hard to save automatically: the
  repair would have to keep the part of the line that is darker or wider than the scratch next to it.

## Tone and colour

- **Deepest shadows darker than 2025.** The flat patches are gone (12-bit f + float colour stage), but in r the 1st percentile
  of v51 v52 v55 v56 v58 is 19 / 26 / 23 / 20 / 20 against 27 / 34 / 29 / 26 / 24 in 2025. Comes from the curve and the
  per-frame stretch, which are unchanged (`tests\2026-12-23-render-033-096\shadows.tsv`).
- **001-032 v31:** the start looks like flicker. The block deflickers frames 0-2 and 16; a camera start-up exposure may need
  `deFlickOverlappedBck` anchored on a later frame, or a longer range.
- **Hand exposure corrections in the masters** (user 2026-12-25: mostly against the camera's auto-aperture oscillation;
  review in `tests\2026-12-25-adjust`, NOTES.md, `runs.tsv`, `bursts.tsv`, `strips\`). All 566 runs of `colorYUV` /
  `autolevels` / `deflickOverlapped*` calls measured in scan, d and r (frame-wide flicker = median of 24 tile deviations).
  - Inside clips the hand values mostly hold: d and r are level. Off: v75 3-6 (frames 5-6 keep a dark gradient in the sky
    that a global gain / gamma cannot reach: a tile-local Inc over ~3-7), v76 4-6 (5-6 still greyer), v72 4-6, the clip
    ends v343 57-58 and v353 76-78.
  - Clip starts (86 runs still off by >= 6 levels in r): the Bck deflicker levels the overexposed first frame in d, but its
    highlights stay compressed, and the colour stage's per-frame stretch (B&W: `s8_autoLevelsF(filterRadius = 0)`; colour:
    GamMac in `AdjustColorF`) takes them back to full range: +13-25 levels again in rc (v269 v276 v300 v346 v197 v253).
    Averaging the stretch over frames would add more flicker elsewhere than it removes (simulated). Option: frames before
    a given k take frame k's stretch points (colour and sharp stages only).
    - **Tested 2026-12-25** (user: try it on v269, v276, v300; `tests\2026-12-25-adjust\startfix`, `startfix_vNNN.png` = d / old r
      / new r): `s8_autoLevelsF(..., head = k)` (new parameter; `tail` likewise for clip ends; default = unchanged), k = the Bck
      anchor (3 / 8 / 4). Frame 0 in r: v269 +17.3 -> +2.7, v276 +13.6 -> +5.8 (the rest is a light leak on the right half of
      frame 0, local), v300 +12.6 -> +3.9. rc is bit-identical from frame k on, r from about k + 3 on.
    - **Applied 2026-12-25** (user: "use startfix where it's applicable") to 47 B&W clips, 49 ends (`startfix\select.py`,
      `select.tsv`). A clip end qualifies if it starts with a Bck deflicker range (`head` = its last frame) or a plain
      `deflickOverlapped` (`head` = the frame after it), or ends with a Fwd range (`tail` = its first frame) or a plain one
      (`tail` = the frame before it); Inc ranges don't. Selected where r is still >= 4 levels off on those frames and a
      simulation on the d statistics predicts >= 2 better: 001-032 v9 v28; 065-096 v74 v76; 097-128 v100 v109; 257-288 v259
      v268 v269 v270 v272 v273 (tail) v276 v281 v287; 289-320 v300 v301 v302 (tail) v309 v315 v319; 321-352 v340 v343
      (head and tail) v344 v346-v352; 353-384 v353 (head and tail) v356 v360 v363 v376 v378 v381 v383; 385-411 v387 v389
      v392-v395 v398 v410 (tail). Colour and sharp re-rendered (`render_all.py`), old rc / r in `startfix\prev\`.
      `verify_all.tsv`: rc changes only before `head` / after `tail` (v109: also frames 2-10 by +0.2-0.8 on average, at most
      2, through its second `s8_autoLevelsF(filterRadius = 9)`); max |E| on the changed frames of r went down in every clip,
      e.g. v269 17.3 -> 2.7, v343 20.1 -> 9.9, v351 25.1 -> 19.3 (frame 0 is a washed-out camera-start frame, see below),
      v389 11.2 -> 0.5. `startfix\compare_all.avs`: old / new interleaved over the changed frames of all 47 clips.
    - Candidates: 232 B&W clips start with a deflicker range, 26 of them still >= 6 levels off in r (v351 v269 v346 v347 v276
      v340 v300 v344 v389 v352 v268 v350 v343 v287 v301 v394 v378 v398 v281 v109 v74 v76 v272 v72 v48 v348). Colour: 102,
      43 still >= 6 off (v142 v253 v138 v195 v193 v232 v151 v157 v141 v197 v236 v152, ...); they need GamMac to analyse the
      anchor frame instead (see v142 below). `AdjustColorF` and `s8_autoLevelsCF` have `head` / `tail` since 2026-12-25
      (default = unchanged); test on v140, v142, v143 in `tests\2026-12-25-adjust\gammac` (`gm_vNNN.png`, `compare.avs`):
      frame 0 of v142 E 17.3 -> 6.2 and no blue cast any more (U 125.6 -> 120.9, frame 1 120.5); v143 E 7.5 -> 4.1, blue cast
      gone; v140 unchanged (its step is in d already: frames 1-2 +7 after the master's deflicker on 0-1).
    - **Applied to the colour clips 2026-12-26** (user: "apply to v142 and v143 and run the colour selection"; done on
      seiki15, `gammac\all\b_select.py` / `b_select.tsv`, `c_apply.py`, `c_result.tsv`, NOTES.md section "GamMac start-frame
      fix applied to the colour clips"; A/B: `gammac\compare_all.avs`, v142, v143 and the 45). Same clip-end rules as B&W:
      98 ends in 97 colour clips; 65 still >= 4 off in the old r (D = max of |E| and the U / V offset from the anchor
      frames); a partial render of the first frames kept 48 that gained >= 2; after the full render 45 stayed and 3
      were reverted. In 47 clips now (k = head): v133 v134 v137 v138 v145 v150 v151 v152 v153 v159 (2), v147 v148 (3),
      v142 (2), v143 (3); 161-192 v161 v169 v174 v176 v177 v182 v190 v192 (2), v162 (1), v167 v178 v179 v180 v183 v184
      (3), v165 v170 v171 (4); 193-224 v193 v195 v197 v203 v204 (2), v194 (3), v217 (4), v209 (8), v206 (tail 20);
      225-256 v231 v236 v249 (2), v240 (3), v253 (6), v243 (13). D in r: median 7.7 -> 4.3, 21 of 45 under 4 now (e.g.
      v253 16.4 -> 1.0, v217 9.5 -> 1.3, v193 14.3 -> 7.5); rc changes only on frames 0 .. head + 8.
      - Not changed: no gain in the test v141 v146 v154 v156 v157 v189 v198 v199 v201 v205 v206 (start) v207; already
        under 4 v164 v166; scene-split blocks worse with `head` in `AdjustColorF` only: v160 8.5 -> 18.6, v191 15.0 -> 19.1,
        v234 12.5 -> 21.0 (test), v175 4.3 -> 6.7, v232 13.2 -> 14.9, v252 5.9 -> 6.5 (full render, reverted). Not tried:
        v256 (head 3, D 5.8), v257 (head 2, D 8.1), special blocks.
      - Worst left: v138 14.8, v232 13.2, v151 11.1, v195 9.9, v236 9.0, v204 8.0, v169 7.7, v193 7.5, v192 / v177 7.3,
        v152 7.2. Not checked whether their step is already in d (as in v140): then only a master change helps.
  - No usable picture: v94 5-6 and v74 5-6 (aperture nearly closed; v73 4-5 similar): interpolate from the neighbours or cut.
    v284 0-1, v351 0, v308 0-1: washed / blurred camera-start frames (keep as a flash or cut). v411 is blank film with
    scratches (the stretch makes a vignette of it). v60 153-155 (pan over snow): offsets irrelevant, the stretch (gain ~5)
    blows up grain; only 30 B&W frames have such a narrow range, a gain cap would touch only them.
  - Untreated exposure jumps of >= 6 levels: 37, mostly camera stops (19) and starts (9). Inside clips: v93 37-42, v264 56-58,
    v389 128-136, v152 4-5, v265 161-162, v359 154-165, v250 2.
  - Any master change needs part 1 onward for that clip (and a shorter pass-1 log if frames are cut).
- **Colour clips: the first frame of every clip needs investigation** (user, 2026-12-25: not only v142 and the clips
  listed so far). v132-v258 (colour film; v255 is B&W) and 257-288 v257 / v258: brightness and tint of the first frame(s)
  against the following ones, in r and against the 2025 render; then a GamMac form of the start-frame fix (below).
  - 2026-12-26: the GamMac form is in 47 clips (see "Applied to the colour clips" above). Still to look at: the clips
    left off there and the worst left; and the 24 colour clips without a deflicker range at frame 0, which the selection
    did not cover: v132 v135 v155 v158 v168 v173 v186 v187 v188 v196 v208 v211 v213 v214 v215 v225 v229 v235 v237 v246
    v247 v250 v254 v258.
- **129-160 v142 looks strange; the 2025 version is acceptable** (user, 2026-12-25; for later research, not analysed yet).
  Colour clip, 25 frames. Master: `deflickOverlapped` on frames 0-1. Colour block: `AdjustColorF(ou = +10, ov = -10, ...)` with
  a blue curve that is steep in the darks (`bluePoints` 26 -> 0, 40 -> 7, 48 -> 33, 66 -> 57: slope ~3 between 40 and 48;
  v140's steep blue curve gave the largest float vs 8-bit differences, see CLAUDE.md), then `s8_autoLevelsCF(filterRadius = 9)`.
  Measured in the review above: frame 0 is +17 levels in r against +3 in d (the clip-start re-expansion). User 2026-12-25:
  it is the first frame, brightness and tint. So the colour-film form of the start-frame problem: GamMac in `AdjustColorF`
  balances and stretches each frame on its own, so the levelled first frame gets its own white balance and levels. A fix
  would let GamMac analyse the anchor frame for the frames before it (`AdjustColorF` already hands GamMac a stack whose top
  frame is only analysed). Check that the 2025 render did not have it: the 8-bit chain was the same, so if 2025 is fine,
  look at what differs (scene detection split frame 0 off in some 2025 blocks, see CLAUDE.md).
- **033-064 v33, v34: dark coats and faces against snow** (user, 2026-12-24; `tests\2026-12-24-v33-v34-shadows`, `lift.png`
  without and `lift2.png` with the sharp stage's SMDegrain). In the f of v34 frame 42 the frame spans about 31-159 (8-bit
  units); half of the coat is at 31-32, the film's black, and the face lies at 32-48. So the coat has no detail and the face
  only a little.
  - Tested: X 2.0 and 2.4 instead of 1.7 (the block's shadow knob), and a local lift (a shadow curve applied to a
    guided-filter base layer only, detail kept).
  - Result: the face gets somewhat lighter, but hardly more legible. The coat turns grey and blotchy: the curve's slope
    at black amplifies the grain around the film's black. X 2.4 also flattens the mid-tones (the building in v33). The local
    lift leaves the snow as it is, but looks about the same on the face.
  - At most X 2.0 for these two clips (colour and sharp stages only, ~110 frames). A curve with a finite slope at black
    (toe) would keep the coat cleaner, but it also lifts the face less.
  - User 2026-12-24: leave them as they are (X 1.7); note kept.
  - The old 720p scan in the same place (`720p\shadows720.png`; 2K 2472 = 720p ~2492, matched by thumbnail correlation):
    - The 2K scan crushes the blacks against a hard floor: 5.7 % of the picture is at 30-31 and 17 % within 8 levels of
      it.
    - The 720p scan has a soft toe: its darks spread smoothly from about 11 to 45, with 5 % within 8 levels of its 0.3 %
      point. So the face in shadow has a little more tonal separation there (eyes, nose).
    - The coat shows no more detail in either scan, only noise. The 720p is also much noisier and has half the
      resolution.
    - Possible use, if ever: blend the 720p's low frequencies into the dark areas of the 2K (the scans need frame matching,
      geometric registration and strong denoising of the 720p first). A lot of work for a small gain on shadowed faces.
      User 2026-12-24: leave it; note kept.
- **033-064 ski clips (v35-v64): darks like v40 / v41?** (user, 2026-12-24: the darks of v40 and v41 look good). All 32 blocks
  have the same colour settings (per-frame stretch, X 1.7 / Y 1.5). `tests\2026-12-24-v33-v34-shadows`: `skiers.png`
  (close-ups), `darkV.tsv` (where each clip's darks sit in the curve), `darkstats.tsv` (rc percentiles).
  - Whole-frame dark statistics do not single out v40 / v41: their darks come out at ~48-49, v38 / v39 at 52-57, v48 at
    59, because large dark backgrounds (forest, riverbank) are lighter than the clothing.
  - The difference is the clothing. It is near the film's black in every ski clip. Median above the black in the f:
    v40 4.0 levels, v38 / v36 3.4, v39 / v35 2.1. In v40 it comes out at ~49 with folds and stripes, v39's sweater at
    ~38, nearly black.
  - To match v40, X would be about 2.1 for v35 and v39 and 1.8-1.9 for v36 and v38. As in the v33 / v34 test the
    clothes would turn grey and blotchy rather than detailed (only 2-4 levels of real tone above black), and dark
    backgrounds would lift too (v39's forest ~57 -> ~74).
  - User 2026-12-24: leave them as they are; note kept.
- **033-064 review options** (seiki15, `tests\2026-12-21-033-064-review\NOTES.md`): X / Y per clip (all 32 have 1.7 / 1.5),
  more deflicker on v35 and v49.
- **To judge on the TV:** matrix option A (601 -> 709 for colour film; brick and red tones slightly warmer than 2025), and the
  AutoLevels scene splits of 15 colour blocks (CLAUDE.md table) plus the three left unsplit (v152, v207, v236, at most 1.1
  levels).

## Framing (crop)

- **033-064 v63 / v64 crop changes** (seiki15's review 2026-12-21, approved then): v63 `top / bot + 14` (frame line in the
  top rows), v64 `left / right + 44` instead of + 60 (bright band at the right edge), `deScratchBlock` x 1080 -> 1096.
  User 2026-12-24: the artifacts are not visible in the A/B comparison. Measured in r (`tests\2026-12-24-v36-lines\edges.py`):
  - v64: in the 2025 r the last ~15 columns are only ~3 levels brighter than the picture beside them (161 / 158). In the
    raw scan the band was +9; stabilisation (edges shifted and filled from other frames) and the colour curve made it
    practically invisible. Now flat (~157).
  - v63: the 2025 r has a thin dark rim at the top, row 0 at 103 against ~150 inside, back to normal after 10-15 rows.
    Now 136 in row 0, normal after ~6 rows. Probably hidden by the TV's overscan anyway.
  - The changes are right in principle but marginal in effect; same picture size, framing moved by 14 / 16 px. User
    2026-12-24: keep them as they are.

## Sharpness

- **001-032 v9** keeps its hand-set plain USM 300 with threshold 1 (`sharp\v9.avs`), the integer USM whose 0 / +7 steps made
  light specks on smooth areas in 033-064. Check it for specks, or switch to `UnsharpMaskPreF(strength = 300, radius = 5)`.

## Hair removal

- The motion-compensated hair fill of `tests\2026-12-10-masks` (now `wrk\1977-1979-0\tests\2026-12-10-masks`, `hair_lib.avs`)
  is postponed; the masters of 065+ keep `deScratchMask` / `deScratchMask2` with the bundle's `maskN.png` (user, 2026-12-21).
- **033-064 v57-v64: the bottom-right gate hair** (user, 2026-12-24: from v57 frame 25 on; remove it automatically?). It is
  the hair that 065-096's `deScratchMask2` (`mask2.png`) removes from v65 on. `tests\2026-12-24-v57-hair`:
  - v58-v64 carry it in mask2's shape. `fit4.py` fits mask2's centre line to each clip's median frame; the shift against
    the default window (x 1390, y height - 350) is within a few px of what the crop implies: v58 (+1, +4), v59 (-3, -2),
    v60 (+1, +3), v61 (0, 0), v62 (-1, +11), v63 (-7, -10; crop top + 14), v64 (-14, -2; crop left + 44). With these shifts
    065-096's repair (DeScratch vertical + horizontal in the block, `deScratchBlock(in_mask, in_block)`) removes the hair
    (`repair3.png`). A faint trace stays along part of the line in v60, v61 and v63, as in 065-096's v65.
  - In v57 the hair has another shape (it settles in). Its own band is traced in the median of frames 85-142
    (`trace2_v57.py`: ±20 px per row around the course read from frames 30 / 100 / 140): `hair_v57_own.png`, 400 x 400 at
    x 1340, y 942, repaired within 16-22 px of the line (`band_v57.png`). The same repair then removes it in frames 30,
    60, 100 and 140, on the hill edge too (`repair2_v57.png`).
  - The hair moves in at v57 frames 22-24 (`start.png`; v57's block drops scan frame 3400, so clip frame k = scan 3401 + k)
    and is settled from frame 25. In the 2026-12-24 r, frames 22-23 show no clear hair.
  - **Done 2026-12-24 (user OK):** `deScratchHairBR(mask_file, x, y)` in the 033-064 master header (065-096's
    `deScratchMask2` repair with mask file and window as parameters; the mask loses its bottom rows where a shifted window
    passes the frame bottom). v57 from frame 24 with `mask8.png` (= `hair_v57_own.png`), v58-v64 with `mask2.png` and the
    shifts above; both masks in the film root and in `033-064\`. All eight blocks open with log lines + 1 frames and the
    scan's props. v57-v64 re-rendered, all four stages (812 frames); the previous r files are in
    `tests\2026-12-24-v57-hair\prev\` for A/B.
- **033-064 v33-v41: a gate hair at the top left** (user, 2026-12-24: v33 on; 2026-12-25: remove it in all of v33-v41). `tests\2026-12-24-v33-knot` (`look.png`,
  `timeline.png`; `look_r.png` = the current r).
  - It hangs from the top edge of the gate, about x 0-450, y 0-150 of the clip. It enters v33 at about frame 31, settles
    by frame 42 and keeps one shape to the end of the clip. v34 has another stable shape, with a dark clump (the knot) at
    about x 120-280, y 0-60 until frames 27-33. It is fixed in the raw frame while the scene pans under it.
  - Smaller arcs in v35 (frame 20), v39 (frame 22) and at the end of v32; none in v42.
  - It survives the pipeline unchanged (`look_r.png`). Part 1 doesn't take it, and neither does the dust filter: it stays
    put, so the neighbours' vectors follow it.
  - Its shape changes between clips and within v33, so one fixed mask is not enough. Options: a mask per stable stretch
    (median-traced as for v57) with the same repair or `ExInpaint`, or the postponed motion-compensated fill
    (`hair_lib.avs`, `hb_fix_band2`: band from a long-window top-hat, filled from motion-compensated neighbours), which
    also handles the knot (too wide for DeScratch).
  - v35-v41 carry a static V (two arms from the top edge, about x 250-560, y 0-110 of the raw clip) until v41 frame 4.
  - **Done 2026-12-25 (user OK, v37 included):** `deHairGate` (`gatehair.avs`, film root), called at the end of each block
    in the 033-064 master (`gateHair`: luma only, raw clip). Hair pixels are filled from scene-aligned neighbours (DePan
    with the pass-1 log), else spatially.
    - v33: detected (dark, thin, gate-static, brighter in the aligned neighbours). v34: the same with a vote over the
      neighbours (`frac = 0.5`) plus the knot as a thick dark blob in a rectangle (frames 0-30).
    - v35-v41: the V's mask (`hairV_ext.png`), moved per frame. The film weaves in the scanner and the hair with it: up to
      16 px between frames, v35 frames 0-21 36 px higher. The offsets were measured per frame on the raw clip
      (`track\match4.py`: the template against the black top-hat) and are strings in the master (`vNN_soff`).
    - v37: the fixed `hairV.png`, no offsets. v41: frames 0-4 only; in frame 4 the hair comes loose (`senv`).
    - Left over (`ab_sheet.png`, `ab_zoom.png`, `dcheck2_*.png`): v34 frames 0-24 a flat grey fill where the knot was, and
      a thin strip at the top edge after frame 30; v37 light patches over the branches in some frames; v33 faint traces;
      v35 a slight fill texture on the building (frames 15, 35); v36 frame 66 a few light blotches.
    - The renders are the test renders, which match the integrated scripts frame by frame (the hair step was compared on
      every frame of the nine clips; the later stages are the repo's scripts). The previous files are in
      `tests\2026-12-24-v33-knot\prev\` (`compare.avs` there interleaves them with the new ones).
    - Pass-1 logs: unchanged (from the clips with the hair). A new pass 1 would see the clip without it.

## Final film (`combined`)

- Eye-check v1 around frames 965-975 (033-064 v55, one frame shorter after the `deFlickOverlappedInc` fix) and the v48 end.
- Possibly a 10-bit final encode (x265 Main10): the per-clip files are 4:4:4 lossless, the final is 8-bit 4:2:0 crf 21, where
  smooth dark gradients can band.
