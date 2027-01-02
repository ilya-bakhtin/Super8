# 1977-1979: possible enhancements and open items

Found during the 2026 re-render (deblockJpeg, dust and scratch removal, 12-bit part 2, float colour stage, UnsharpMaskPreF).
Nothing here is applied yet unless an item says so. Pictures and data live in the tests folders on the NAS working folder
(`\\seiki5\n\Media\video\Super8\wrk\1977-1979\tests\...`).

Most scratch items change deshake part 1, so a fix means all four stages again for the clips it touches (laptop: about
8 s per frame for B&W, seiki15: about 11-12 s per frame for colour film). Collect the fixes and re-render the affected clips
once.

## Fixes after the full visual compare (user 2026-12-28: "please do as much as possible unattended")

Index only; details, numbers and test folders in the items below. Previous working files of every applied item are in its
test folder under `prev\`, with a `compare.avs` (2025 / previous / new).

Applied 2026-12-28 (rendered on seiki15, working folder updated):
- **v275, v372**: V3 = cut from `full_nodb` (the scan before `deblockJpeg`), no dust filter, thSAD 900, 2025-style sharp;
  reproduces 2025 (d891cb13). Tone and colour, v275; item 5a.
- **v284 start**: `head = 13` (d891cb13). Tone and colour, "No usable picture".
- **v72 frames 5-7**: variant C, ramp between frames 4 and 8 (981ecbbc). Item 5a.
- **v404 frame 46**: without the dust filter (b816030c). Item 5a.
- **v280 coat buttons**: the d kept in 8 rectangles on 40-80 (`spotKeepRect`, 1c3be512). Item 5.
- **v274, v100 ski poles**: the picture without the scratch / dust filters kept in rectangles on the broken frames
  (f077df51, 46915db8). Item 7.
- **v1 buttons, v172 flowers**: bright-object guard gM in `spotRemoveMC` (`bguard`, default off; 8af20db2, 252f9d65,
  4549e18e). Item 5.

Applied 2026-12-29 (rendered on seiki15, working folder updated):
- **Colour batch** (JOB 28 B; 901f2690..a256db9d; `tests\2026-12-28-colour-batch`, `compare.avs` = all 55 changed clips,
  previous / new r over the changed frames, `compare_NNN-MMM.avs` per bundle): master deflicker at the start or end of 46
  colour clips, `full_nodb` for 6 posterised clips (v104 v105 v107 v190 v211 v213), colour `head` / `tail` / `clamp` in 20
  clips, 5 scene-split blocks made one call with `head`. The mid-tone flash at the clip starts is gone (e.g. v187 D 33 -> 6).
  New side effect: a black-level bump on the first frames of some clips (below). Tone and colour, "Colour batch result".
- **v289 frame 105**: the speck near the boy's shoulder and two darkened light edges of the arm / hand, from the dust
  filter; the d kept in two rectangles (JOB 29 A / A2; 696b849d, 2e60e21e). Item 5, v289.

Applied 2026-12-30 (JOB 31, seiki15, 2026-12-29 22:01 to 2026-12-30 13:29; scripts 927b7d9d and 657563cf..e0907b8a; driver,
log and file list in `tests\2026-12-29-rerender\`: `j31.py`, `j31.log`, `j31_final.txt`):
- What: rc and r of all 125 colour clips (full-range read; cb in v158 v173 v175 v188 v198) and of the 280 B&W clips
  (`ignore_low = 0.001`; v297 and the V3 clips keep 0.003); v107 and v190 back to `full` (d, f, rc, r); v411 V3 (d, f, rc,
  r). The user's verdicts are below.
- 822 files replaced. The previous ones are in `wrk\1977-1979\prev-2026-12-29\` (41.9 GB; nothing deleted). 686 rendered;
  v190's d and f from before the colour batch moved back (framemd5 = the repo part 1 / part 2); 134 JOB 28 C renders
  (67 B&W clips, rc and r) moved in after the first 5 frames matched the repo scripts (framemd5). Every file: frame count
  = the previous file's, silent AAC track; checked when written and again after the run.
- One hang: v401's sharp render (ffmpeg at the open, no progress, 0 CPU for 14 min). Stopped, the previous r restored,
  the re-run took 30 s. Did not repeat.
- v107's d from before the colour batch (laptop, 2026-12-22) differs from today's seiki15 render in 0.1-0.45 % of the
  pixels on 19 of 23 frames (up to 54 levels; scratch repairs), although part 1 (scripts, `deScratchFilm`, `deScratchMC`)
  has not changed since 5ca8801c. Check (seiki15, `tests\2026-12-30-v107-d-repro`, NOTES.md there): part 1 itself varies
  from run to run, on both machines. Cause (2026-12-31, after a first reading that blamed DePanEstimate): a bug in
  `deScratchBlock` with `ratio` (merge through a mask 1/3 the block's size, so garbage outside its corner), called only in
  v107 and v109. Fixed and both clips re-rendered in JOB 32 (below).
- Speed on seiki15: B&W about 2 s per frame (colour 0.35, sharp about 1.7); v256's colour stage 5.8 s per frame (32.5 on
  2026-12-24).
- To look at: v173 cb (not in the cb test), v175 cb (matches the start to frames 4-5 only), v411 V3, v107 (now JOB 32's
  render) and v190, and the full-range colour look overall.

Applied 2027-01-01 (JOB 32, seiki15; fix e1a7b123; driver, logs and NOTES.md in `tests\2027-01-01-v107-v109-fix\`):
- `deScratchBlock` with `ratio` fixed: the mask is scaled back with the block (`PointResize`), so the merge no longer reads
  past it. The result is the descratched block everywhere; the block stays at 1/3 resolution, as in every render before
  (CLAUDE.md, mvtools / determinism). Real data: the first ratio call of v107 and of v109, 3 processes each, 1 result,
  equal to `b = b_ds`.
- 097-128 v107 and v109 re-rendered (d, f, rc, r). The previous files are in `wrk\1977-1979\prev-2027-01-01\` (nothing
  deleted). Frame counts (23, 34), AAC track and stream tags as before; a second run of part 1 gives the same frames (0-19).
- New vs previous, luma (chroma unchanged):
  - d: in the block and around it (v107 25 % of the block's pixels, mean |diff| 0.84, max 66; v109 29 %, 1.39, 115).
    Outside, mean |diff| below 0.001; v109 frames 8-13 up to 0.033 (scratch repairs elsewhere).
  - f: part 2's motion search spreads it a little (outside: mean |diff| 0.01-0.17; v109 up to 0.87, 1.36 on frame 10).
  - rc: the per-frame stretch sees a different block, so the rest of the frame moves by -0.02..-0.10 levels on most frames
    (v109 frame 10 +0.85, still between its neighbours on a rising ramp).
  - r: the sharp stage turns that into grain-level differences over the whole frame (outside the block mean |diff| 1.8-3.0
    on the shifted frames, signed at most 0.09, v109 frame 10 +0.41). The sharp stage itself reproduces exactly.
  - Render times on seiki15: v107 d 75 s, f 136, rc 16, r 54; v109 d 112, f 130, rc 22, r 70.
- To look at: v107 and v109, the strip near the bottom left (raw clip x 300-399 / 230-359, the bottom 450 / 480 rows).

User verdicts on the eye-check list (2026-12-29; recorded only, the work starts after all verdicts):
- Black level at the colour clip starts: cb is the best (`tests\2026-12-29-start-black`); it goes to v158, v173, v175, v188,
  v198 (below). Applied 2026-12-29 (seiki15, JOB 31 A, 657563cf..e0907b8a): `s8_blackMatchCF(last, ref)` in
  s8_functions, references measured on the new chain (full read): v158 0-13 -> 19.8, v173 0-12 -> 23.8 (not in the test;
  to look at), v175 0-3 -> 29 (its whole clip sits higher: cb only matches the start to frames 4-5), v188 0-2 -> 22.8,
  v198 0-12 -> 18.4 (+ head 3, clamp). Each script equals the test chain (framemd5). Rendered in JOB 31 (above).
- Colour batch, the previous render is better in: v107 (its batch change: cut from `full_nodb`); v190 (cut from
  `full_nodb`; the previous render has the posterised darks, P 39.9 % in d). Both go back to `full`. v138 (master Bck at
  the start; colour: scene split removed + head 3) was flagged too, then kept (below).
- Colour batch, previous better, but the start's black level is the issue: v158, v173, v175, v188, v198. User: use cb for
  v158 and probably for v173 and v175 (instead of a revert). v158, v175, v188 and v198 are cb test clips; v173 has the
  bump but was not in the test (it has the clamp already, so cb = b added). v198's batch change is the master Bck only
  (its colour change was reverted); cb flattens its start blacks (34-40 -> 19-20), mid-tone D 12.3 -> 14.2.
- Colour batch: every other changed clip is kept (v132, v167, v179 included). v191, v201 (cb test clips, not flagged) and
  v138: the current renders look good on their own ("when nothing is to interleave"): kept, no cb, no revert.
- S1 0.001 for the B&W clips (`tests\2026-12-28-stretch-low-scan`): 0.001 is good in all clips except two of the three
  that overshoot 2025: v297 keeps 0.003; v411 (blank film after the end) as close to 2025 as possible: V3, like v275 /
  v372. v107 was not flagged; it goes back to `full` (colour batch verdict above), which moves its low point.
- Cuts: in the final `combined\1977-1979.avs` only, not in the bundles. Already there (working copy 2026-12-29): v235 0,
  v284 0, v351 0 (`trim(1, 0)`); the last frame of v161, v177, v207, v231, v236 (`trim(0, frameCount - 2)`) and of v131
  (2027-01-01; the 720p comparison list skips v0o 6524 with it) and of v410 (2027-01-02: a damaged scan frame, a splice
  over the lower ~40 % that the dust filter turns into a half-ghost; seiki15 JOB 34, `tests\2027-01-02-v409-sync`, which
  also found that the 720p has no picture for v409 73-80: the comparison list holds v0o 24055 there and v410's stretch
  is retimed to the measured positions), besides about 40 other first / last-frame trims from
  2025 (v148, v195, v199, ...); v153-v155 left out as in 2025 (but the new `v129_160` line still lists `v153.FR` ..
  `v155.FR`: fix when assembling). Not there: v151 0, v308 0-1, v284 1; mid-clip v94 5-6, v74 5-6 (v73 4-5 similar):
  interpolate or cut, user's call when assembling.
- v274 frame 210: leave as is. It gets 0.001 like the other B&W clips (colour / sharp; the frame-210 patches are part 2).
- Ski poles v39, v40, v48 (033-064), v71 (065-096): leave as is (first answered thSAD 300, then changed).
- SMDegrain `dct` (`tests\2026-12-27-dct`): leave `dct=1` everywhere, v60's skier included.
- v275 and v372 (V3, the 2025 look): fine.
- v284 start (A, `head = 13`): fine. Later, not now: maybe a re-render of the start with 720p donor frames.
- v72 5-7 (C): fine.
- v404 frame 46 (applied: the whole frame from the d): fine.
- v280 buttons (applied: 8 `spotKeepRect` rectangles): fine.
- v274 poles (rectangles): good. v100 poles: keep the current fix for now, but the problem is still there on frames 44,
  45, 46, 59, 60, 61 (outside the 4 rectangles; cause not checked yet: part 1, dust filter or gate-hair mask).
- v1 buttons and v172 flowers (guard gM): fine.
- v289 frame 105 (two rectangles): fine.
- Colour matrix (exact 601 -> 709) and the AutoLevels scene splits: keep the current settings; both stay on the TV list.
  The user believes the splits are correct.
- Range in the colour stage: `AdjustColorF` reads the full-range f as limited (as 2025; the per-clip tuning was made on
  that reading). The user asked to see what the correct (full-range) read changes: `AdjustColorF(..., full = true)` (new,
  default unchanged, synthetic md5 identical), test on seiki15 (JOB 30, `tests\2026-12-29-colour-range`).
  - Result (NOTES.md there; `f_clip.txt`, `j30.txt`, `j30_diff.txt`, `sheet_vNNN.png`; `compare.avs` = 2025 / current /
    full, 1176 frames, and `compare_NNN.avs`). Clipping by the limited read, all 126 clips with `AdjustColorF` (GamMac's
    window, after `ou` / `ov`): median 0.005 %, mean 0.22 %, 5 clips above 1 %. Y outside 16..235 is rare (at most 0.11 %
    below, 0.36 % above); the clipping comes mostly through the chroma: R < 0 in dark areas with large offsets (v139
    10.2 %, v140 1.2 %), RGB > 255 in bright saturated clips (v239 3.7 %, v226 1.1 %, v186 1.0 %). The full read clips at
    most 0.12 % (v252, v254: white highlights).
  - Rendered v139, v239, v140, v226, v186, v209, v252, v176 (control without clipping; without `full` framemd5-identical
    to the working rc and r). In rc the change is tone only: mean |dY| 0.35-1.97, mean shift -1.5 (v209) .. +1.5 (v186);
    the sharp stage adds 1-1.8 levels of grain-level difference. v176 changes as much as the clipped clips: the effect is
    mostly GamMac seeing a lower-contrast input, not the recovered pixels. 2 % / 98 % points within 1; highlights better
    where they clipped (v239 >= 234 4.96 -> 3.35 %, its brightest white keeps more gradation; v252); shadows <= 17 less
    crushed in v139 and v209, more in v239, v252, v176; chroma +0.2..+1.8 (v139 -0.9). In the sheets current and full
    look nearly the same; 2025 differs from both far more.
  - Side finding: v239 frame 0 is the tail of the previous shot (2025 too); frame 1 has blotchy film damage on the wall
    map, already in the d, which sat 2.1 turns into blue / orange blotches in the current r (2025 r frame 1 clean). The
    master deflickers 0-1 together. Not investigated (`thumbs\v239_{d,f,r,2025}_all.png`).
  - **User 2026-12-29: full range looks better, even without changing the UV offsets.** `full = true` is the default since
    927b7d9d; all colour clips re-rendered in JOB 31 (above; with cb, B&W 0.001, v107 / v190 back to `full`, v411 V3).

Still open (user's call):
- **Cuts** not yet in `combined\1977-1979.avs`: v151 0, v308 0-1, v284 1; mid-clip v94 5-6, v74 5-6 (v73 4-5 similar);
  and the `v129_160` line still lists v153-v155. When assembling (verdicts below; candidates in Tone and colour).
- **v100 poles** on frames 44-46 and 59-61, outside the 4 rectangles: cause not checked (part 1, dust filter or gate-hair
  mask). Item 7.
- **v239 frames 0-1**: frame 0 is the tail of the previous shot (a cut candidate); frame 1's film damage turns into blue /
  orange blotches with sat 2.1 (range item below). Not investigated.
- **v284 start**: maybe a re-render with 720p donor frames, later.
- On the TV: colour matrix and the AutoLevels scene splits (kept as they are). Also the sharp stage's halos: rc is exactly
  16..235, but `UnsharpMaskPreF` 500 clamps only at 0..255, so r has luma below 16 / above 235 that a limited-range
  display clips (the user saw a full-range histogram in the 001-032 r, 2027-01-01). JOB 33 (seiki15,
  `tests\2027-01-01-r-range\`, all frames of v1-v32): clip medians 0.86 % below 16 and 1.59 % above 235, 2025 r 0.77 / 1.72,
  JOB 31's previous r (0.003) 1.12 / 1.59. Edge halos and texture peaks, no clipped areas (`sheet_v5_f6.png`: roof slat
  gaps, window frames, sky along the roof edge). Worst: v5 3.8 % below 16, v6 3.2 % above 235. Not changed.
- Decided and applied, kept here for the numbers: the colour start black level (cb, JOB 31; `tests\2026-12-29-start-black`;
  the crushed first frames of v158 / v191 come from the sharp stage, not fixed) and the B&W stretch low point 0.001 (S1,
  JOB 31; `tests\2026-12-28-stretch-low-scan`: S1 closes a median 30 % of the gap to 2025, no effect on 17 clips, among
  them the darkest; above 2025 on v411, v297, v107). Left as they are (user): v274 frame 210, ski poles v39 v40 v48 v71,
  v31 buttons, v212.

## Scratch and dust removal (`spots.avs`)

### 1. Colour film: scratch removal is weaker than on B&W (user, 2026-12-24)

Seen on the colour bundles (129+). Not analysed on real frames yet.

**User 2026-12-27: probably not weaker after all.** The colour film is much more damaged, so the result is not ideal, but
the share of repaired defects looks about the same as on B&W. To be eye-checked; the measurement proposed below waits for
that. Possible causes, if it does turn out weaker:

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
- **161-192 v172** (user, 2026-12-27; colour, 67 frames): bright objects, probably flowers, removed from a grass field.
  Probably the same cause (small bright blobs on a texture that the compensated neighbours don't match); not yet confirmed
  which filter. Asked seiki15 (`tests\2026-12-27-v172-flowers`): frames and filter, then a test of the guard below on v172,
  v31 and v1, with its cost on real dust, and whether other grass / flower clips are affected.
- **289-320 v289 frame 105** (user, 2026-12-27; B&W, 165 frames, thSAD 300): everything good except the boy's hand in frame
  105. Probably a fast-moving hand taken by the dust filter or faded by SMDegrain (as the poles, item 7). Added to seiki15's
  v172 check (which stage, and whether the guard keeps it).
- **289-320 v317 frame 3** (user, 2026-12-27; B&W, 42 frames): the woman's face. The pass-1 log has a jerk there (frame 3
  dx -45, rot -0.74; frame 1 skipped; the log also has appended partial re-runs), so probably the motion compensation fails
  (dust filter or `deScratchMC`) or `deScratchFilm` gets a wrong scene motion. Added to the same check.
- **Result of the check** (seiki15, `tests\2026-12-27-v172-flowers\NOTES.md`):
  - v172: `spotRemoveMC` removes the flowers (6-67 bright pieces per frame, 3244 in all); part 1 removes almost none,
    SMDegrain only fades grain-sized specks. The flowers flicker from frame to frame, so the 3-frame vote can't tell them
    from white dust.
  - Bright-object guard (test copy `spots_guard.avs`; `bguard = 0` = the repo): variant gM gives back 56-60 % of the
    flowers (75-79 % of their pixels) and keeps the v1 frame 72 and v31 frame 10 / 11 buttons (no other variant does), at
    a small cost in real dust (v137 frame 49 blob, soft specks and blotch centres in v391). Kept on the benchmark: v172
    91.4 %, v1 98.1 %, v31 95.7 %, v137 97.8 %, v391 99.5 %. seiki15 leans to gM if a global change is wanted. v172
    through all stages with g20: `v172_g20_r.mp4`, `compare.avs` = 2025 / current / g20.
  - v289 frame 105 and v317 frame 3: part 1 is innocent (0.08 % / 0.05 %). The dust filter drops the large moving objects;
    no global stricter setting is free (on v391 / v137 it gives back real dirt blobs and hairs). Per clip, checked on the
    whole clip:
    - v317 `spotRemoveMC(fsharp = 0)` (the findability test also for sharp detections) is clean: 23863 px given back,
      22137 of them the face of frame 3, the rest small edges of moving bright shapes; no dirt given back
      (`v317_FS0_kept.png`). Usable as a plain setting in `v317-2.avs`.
    - v289 `spotRemoveMC(wide = 48)` gives back the hand of frame 105 (86 % of it), but also ~8 large dark one-frame dirt
      blobs on frames 47, 52, 57, 77, 81, 122, 125 (`v289_W48_kept.png`). So only frame 105 from it (splice, as v263 /
      v131).
  - **Applied** (8274cd20; `v289-2.avs`: frame 105 from `spotRemoveMC(wide = 48)`, `v317-2.avs`: `fsharp = 0`), part 2,
    colour and sharp rendered on seiki15 (previous f / rc / r in `tests\2026-12-27-v172-flowers\prev\`, `j20_check.txt`):
    v289 f / rc differ only on 102-108, r on 99-111; v317 f / rc on 0-8 and slightly (<= 2.3 % of the pixels) on 26-35,
    38-41 (where the whole-clip check found the mask different), r on 0-11 and 23-41. `j20_sheet.png` / `j20_crops.png`
    (2025 / previous / new): the hand and the face are back as in 2025; the dark diagonal smear above the hand in 2025 is
    film dirt, removed in both new renders. A small black / white speck near the boy's shoulder (r about x 670, y 710,
    frame 105) is in the previous and the new r, not in 2025; unrelated, not looked at.
  - **The shoulder speck** (seiki15, JOB 28 D, `tests\2026-12-29-v289-speck\NOTES.md`): `spotRemoveMC` (plain and
    `wide = 48` alike) takes the light edge of the fast-moving arm for bright specks and fills them from mismatched
    motion-compensated neighbours. The d is clean there; 2025 had no dust filter. Fix: `spotKeepRect(c, d, 105, 105, 790,
    800, 860, 930)` in `v289-2.avs`, or frame 105 from the d.
  - **Applied 2026-12-29** (seiki15, JOB 29 A / A2, 696b849d, 2e60e21e; NOTES.md sections there): `v289d = v289` before
    the dust filter, and after the frame-105 splice `spotKeepRect(v289d, 105, 105, 790, 800, 860, 930)` (the speck) and
    `spotKeepRect(v289d, 105, 105, 860, 975, 910, 1105)`: the same false detection had turned a light notch of the arm
    (about 865-882, 982-1005) into a dark one and filled a light block of the hand (880-905, 1067-1100) with dark, in the
    previous render too. All detections in the rectangles sit on the arm's light edge and the d holds no dust there.
    `j29a_crop.png`, `j29a2_crop.png`: the new f / r match 2025 there. Part 2, colour, sharp rendered; f / rc differ only
    on 102-108 (part 2's SMDegrain, tr = 3), r on 99-111. Previous files: `prev\` (before A), `prev2\` (A).
- **257-288 v280** (user, 2026-12-28, in the full visual compare: "buttons"; B&W, 93 frames, `full.trim(14352, 14444)`,
  thSAD 400, master Bck 0-4 and `colorYUV` on 89-92). Probably the same as v1 / v31. Asked seiki15
  (`tests\2026-12-28-v280-buttons`): which frames and filter, and what the guard gM, `fsharp = 0` (v317) and `wide = 48`
  (v289) keep on v280, with their cost in real dust there.
  - Result (NOTES.md there; `crop_v280_A57-64.png` / `B68-74` / `C78-80` / `D45-52` = 2025 r | r now | changes | d0 | d |
    after dust | f; `buttons_0..10.png`; `j23_share.txt`, `j23_bstage.txt`): the man's black double-breasted coat buttons
    (bright oval highlights, two columns ~120 px apart, frames ~41-80, motion-blurred streaks on 78-80). `spotRemoveMC`
    alone: button lift over the surround (36 pieces) d 35.3 -> after the dust filter 2.8 -> r 6.3 (2025 r 61.2); part 1
    and SMDegrain take none. They move further than the neighbour search reaches, so they look like one-frame white dust,
    and blink (frame 70: upper pair kept, lower pair removed). Clearly visible on 14 frames (47, 52, 57, 58, 63, 64, 68-70,
    73, 74, 78-80), affected 19. Also half-repaired bright stripes that end up as spots in r (2025 whole): 45 (snow stripe
    between the legs -> white dot with a black halo; black notches on the boy's trouser edge), 74, 77, 78 (black holes),
    80 (black dot), 59-60 (gaps in the scarf highlight).
  - Variants (dust masks, whole clip; replaced pixels kept against the repo filter): gM gives back 79 % of the button
    pixels (27 of 36 >= 80 %), plus 16301 px of mostly scene content and 7 dark pieces (595 px), misses 49, 69 left, 78;
    97.1 %. `fsharp = 0`: 42 % (only 70-80), one dark speck (frame 90); 99.3 %. `wide = 48`: 0 %, one dirt blob (59); 99.9 %.
  - Proposed (not rendered): keep the d instead of the `spotRemoveMC` output in rectangles in `v280-2.avs` (deshaked
    coordinates, end exclusive): 40-44 x 680-860 y 700-940 (x 873-909 has real dirt on the boy's fur collar); 45-62 x 680-940
    y 700-940; 63-80 x 450-800 y 820-1342; 45 x 700-820 y 1040-1170 and x 1020-1120 y 1030-1140; 74 x 230-330 y 1150-1342;
    77 x 100-200 y 1150-1280; 78 x 50-140 y 1190-1310. The windows hold 16717 replaced px (12180 the buttons, the rest the
    41 / 42 buttons, the stripes and scene content), no dirt (`window_other.png`). Part 2, colour and sharp: ~8 min on
    seiki15; f changes on 37-83.
  - **Applied 2026-12-28** (1c3be512; user's unattended go-ahead): `spotKeepRect(c, src, f0, f1, x0, y0, x1, y1)` (new in
    `spots.avs`: keeps `src` inside the rectangle on frames f0..f1, the rest unchanged) puts the d back in the 8 rectangles
    after `spotRemoveMC` in `257-288\deshake\v280-2.avs`. Part 2, colour and sharp rendered: f / rc changed on 38-83, r on
    35-86 (framemd5). `j27_sheet_v280.png`: frame 52's lower buttons back as in 2025, the stripe on 45 without the halo.
    `compare.avs` = 2025 / previous / new, 37-83; NOTES.md has a JOB 27 section.
- If it is fixed: a v31-only exclusion window in `001-032\deshake\v31-2.avs` (keep the `v31d.mp4` picture where the
  buttons are), or `spotRemoveMC` with a lower `maxr` / stricter `agree` for this clip. Only parts 2, colour and sharp
  would be re-rendered. A window doesn't suit v1 (the coat moves through the frame). A general guard instead: for a
  bright detection, look for a blob of similar size and brightness within about 20 px in both neighbours (not
  compensated). A button that moved finds one, a white speck doesn't. The same guard may help the ski poles (item 7,
  v75).
- **Guard applied per clip 2026-12-28** (user's unattended go-ahead; seiki15, `tests\2026-12-28-guard\NOTES.md`): the test
  guard is in `spotRemoveMC` as `bguard` (radius, default 0 = off) with `bgk`, `bgo`, `bgseed`, `bgb`, `bgmc`, `bgdk`
  (8af20db2; `show = 9`: 128 = given back, 192 = replaced bright, 255 = replaced other). Default bit-identical (synthetic,
  120 / 120 frames in five modes, and v280's part 2 on all 93 frames). gM (`bguard = 6, bgk = 0.5, bgo = 12, bgseed = 3,
  bgmc = true, bgb = 2, bgdk = 3`) in 001-032 `v1-2.avs` (252f9d65) and 161-192 `v172-2.avs` (4549e18e); part 2, colour
  and sharp rendered (previous in `prev\` there). Given back: v1 1.9 % of the replaced pixels (98.1 % kept), v172 8.6 %
  (91.4 % kept), the JOB 4 shares. `sheet_v1_buttons.png`: the buttons of 70, 72, 74, 76, 88 back as in 2025;
  `sheet_v172_field.png`: more small white flowers, subtle at 1x. `compare_v1.avs`, `compare_v172.avs` (2025 / previous /
  new, whole clips). v31 left as is (user).

### 5a. The dust filter patches the bright frames of flickering scenes (257-288 v275; seiki15, 2026-12-27)

`tests\2026-12-27-v275-old`: NOTES.md, `compare.avs` (2025 r / current r), `compare_rc.avs`, `v275_f13_sheet.png`.
- v275 has a strong 3-frame brightness flicker (d frame means 80, 106, 87, 82, 110, ..., up to ±25 levels). `spotRemoveMC`
  takes each bright frame as "brighter than both neighbours" and replaces 20-37 % of every third frame (2, 4, 7, 10, 13, ...)
  with compensated neighbour content: in frame 13 the bright sky band and the bright parts of the sails become a patchwork
  with blocky edges. Visible in the current r; the 2025 r is clean. It also darkens (d mean 84.6 -> 75.7, 99.7 % point
  233 -> 190). After a deflicker of the d the filter replaces at most 5 % (mean 2.1 %): the flicker is the trigger. Part 1 is
  harmless.
- The edge frames already have a level match (`edlev`, 2026-12-22); the inner frames don't. Fix ideas: a level-matched dust
  filter on every frame; per clip, no `spotRemoveMC` (v275: plus thSAD 900, see Tone and colour).
  First try (test copy: `spotEdgeLevel` on every frame, window 64, clip ±24): replaced share max 37 -> 32 %, mean 13.7 ->
  9.8 %, so only partly (`tests\2026-12-27-flicker-patch\v275_f13_lev_sheet.png`). The flicker looks multiplicative (the
  highlights move more than ±24); not a fix as is.
- Camera starts may be hit the same way: their first inner frames are often brighter than both neighbours (frame 1 the
  brightest, first-frame analysis). seiki15 scans all clips with such frames (`tests\2026-12-27-flicker-patch`, replaced
  share per frame) before the master-change renders, and holds affected clips back so their parts 1-2 run once.
- **Scan 2026-12-27** (NOTES.md there; sheets `vNNN_fNNN_dust.png` = d | dust filter with the replaced areas outlined; piped,
  no renders). Pre-filter over all 411 d: frame mean >= 8 levels above both neighbours in 9 clips (v275 27.7, v131 27.6,
  v263 17.9, v404 14.7, v372 11.3, v302 10.8, v258 10.3, v377 9.9, v253 8.4), >= 5 in 29. Scanned 77 clips (all master-change
  clips, the 29, 14 with many tile candidates): replaced share per frame, non-edge frames > 5 % flagged.
  - Patched because the frame is brighter: v275 (36 of 53 frames, up to 37 %), v302 frame 3 (27 %; the bright frame after
    the camera start: rectangular grey patches on the wall, patchy faces), v263 64 (18 %; a grey slab in the snow), v372 1
    (15 %) and 6 (10 %), v72 6 (10 %; right half brighter, grain replaced over it), v258 4 (5.6 %).
    v302 frame 3 (user, 2026-12-27): probably damaged in the source; interpolating it from frames 2 and 4 may be better.
    The master already crushes it (`autolevels(gamma = 0.1)`), and the pass-1 log puts it 85 px off its neighbours while
    2 and 4 are aligned within ~2 px. Test asked of seiki15 (`tests\2026-12-27-v302-f3`): `MFlowInter` between the levelled
    frames 2 and 4, log lines 3-4 replaced by half the 2 -> 4 motion each; a 720p donor frame if one is clean. User: the
    donor frame if possible, the interpolation only as the fallback. No clean donor: v302 frames 0-4 match v0 16246-16250
    (offset full - 22, as v305 / v306; `j12_match.py`), and v0 16249 is the same bad frame, motion-blurred by the camera
    jerk and washed out, only with less dirt (`v302_f2-4_vs_v0.png`): a defect of the film, not of the scan. So the
    interpolation is rendered (test master `scripts\master_a.avs`, test log with lines 3-4 = dx 1.07, dy -0.91, rot -0.018,
    zoom 0.99626; preview `v302_a_master_f2-4.png`). Rendered, all four stages in the test folder (`v302_a_*.mp4`, NOTES.md;
    `v302_strip_f1-5.png` = levelled scan / 720p / 2025 r / current r / variant r; `compare.avs` = 2025 / current / variant,
    frames 0-20): frame 3 is a clean in-between, no patches, no blur, no visible ghosting. Without the 85 px jerk in the
    log Deshaker plans a steadier path at the start, so the framing differs over the first frames (mean |difference| 6-20
    levels on frames 0-10, ~2 on 20-50, < 1 from frame 56). **User 2026-12-27: use the interpolated frame 3.** seiki15
    puts the master code and log lines 3-4 into the repo (checked: part 1 identical to the test d), and the test renders
    replace the working ones (previous ones in `tests\2026-12-27-v302-f3\prev\`). **Done** (43a28cf3): part 1 from the
    repo identical to the test d on all 207 frames (framemd5); the working folder has the new d / f / rc / r;
    `compare.avs` there = 2025 / previous / new r.
    v372 as a whole (user, 2026-12-27): the 2025 render is better in almost all frames; the step that degrades it is not
    clear. 108 frames, the master only crops; thSAD 400 (2025: 900) in part 2 and sharp; partly filmed off a TV. seiki15
    builds a ladder from 2025 to now, one change per rung (`tests\2026-12-27-v372-ladder`: colour / sharp changes on the
    2025 f, part 2 without the dust filter / with thSAD 900, part 1 without `deblockJpeg`), with the filters' replaced share
    per frame, numbers and a compare script.
    **Ladder result** (NOTES.md there; `compare.avs` = R0-R6 interleaved, 320 frames, labelled). On the r, frames 0-10 /
    45-60 / 95-107, mean / 10 % / 90 % | grain flat / textured | detail:
    R0 2025 r 86.7 / 30 / 173 | 2.82 / 6.33 | 2.11; R1 2025 f -> current colour + sharp 85.4 / 29 / 172 | 2.40 / 5.31 | 1.44;
    R1b 2025 f -> current colour -> 2025 sharp 86.6 / 30 / 173 | 2.83 / 6.23 | 2.00; R2 d -> no dust filter, 900 -> sharp 900
    83.6 / 25 / 171 | 1.76 / 5.17 | 1.29; R3 + dust filter 83.2 / 26 / 171 | 1.77 / 5.05 | 1.28; R4 no dust filter, 400
    82.9 / 25 / 170 | 1.79 / 5.45 | 1.32; R5 current r 82.8 / 25 / 169 | 1.80 / 5.35 | 1.32; R6 part 1 without
    `deblockJpeg` -> as R2 84.9 / 28 / 172 | 2.37 / 5.27 | 1.43.
    - The colour stage is not the cause (R1b = 2025 within 0.1).
    - `deblockJpeg` is the biggest change: R2 -> R6 flat grain +35 %, detail +11 %, mean +1.3, 10 % point +3; R6 lands next
      to R1, so the gap between the 2025 f and the current f is almost all `deblockJpeg` (its smoother blacks also darken
      the shadows through the per-frame stretch).
    - The sharp stage is second: R1 -> R1b (thSAD 900 + plain USM 500 threshold 1 instead of 400 + `UnsharpMaskPreF`)
      detail 1.44 -> 2.00, textured grain 5.31 -> 6.23, mean +1.2.
    - The dust filter and thSAD are small here (mean -0.4 / -0.7, grain unchanged); the dust filter replaces 1.7 % on
      average (frame 1 14.8 %, 6 10.0 %, 101-106 6.6-9.6 %, TV lines), part 1 <= 0.42 % per frame. The smeared bottom band
      on frame 107 is in the source (2025 too).
    - So for v372 the 2025 look comes from more grain and detail: without `deblockJpeg` and with the 2025 sharp stage.
      Per-clip options (user's call): part 1 without `deblockJpeg` (all four stages), and / or the 2025-style sharp
      (sharp only; the integer USM's specks on smooth areas, see Sharpness, to be checked).
    - **User 2026-12-28, in the full visual compare: the 2025 render is definitely better.** The two causes were measured
      one at a time, not together. A full variant as v275's V3 (part 1 without `deblockJpeg`, no dust filter, thSAD 900,
      2025-style sharp), all four stages, asked of seiki15: `tests\2026-12-28-v372-v3`.
    - **Result** (NOTES.md there; `v372_strip.png` = 2025 / current / V3 / V3b, frames 1, 6, 50, 103; `v372_crop.png` 1:1
      faces; `compare.avs` whole clip, 4 interleaved; files `V3_f/_rc/_r.mp4`, `V3b_...`). Whole clip, r mean / 10 % / 90 % |
      grain flat / textured | detail: 2025 86.5 / 30 / 171 | 2.84 / 6.35 | 2.12; current 82.6 / 25 / 168 | 1.81 / 5.44 |
      1.33; **V3 86.1 / 30 / 171 | 2.82 / 6.24 | 2.00: reproduces 2025**, as on v275. V3b (dust filter kept except on
      101-106) 85.9 / 30 / 171 | 2.82 / 6.18 | 1.99. On frames 1 and 6 (brighter flicker frames) the dust filter replaces
      15.5 % / 10.5 %: large bright background areas swapped for the darker neighbours (the map's own dark marks wiped into a
      wavy blur, the right wall's stripes a flat mottled patch, a darker rectangle on 6); the current r has the same
      patches plus a black hole in the forehead on frame 1 (a half-repaired one-frame light smudge, the only real dirt
      there, a faint mark in 2025). Elsewhere 0.2-4.4 % per frame, no visible real dirt removed. seiki15 picks V3: keeping
      the filter would need 1-6 and 101-106 excluded and would then remove hardly any dirt.
    - To apply: the clip from a non-deblocked scan (per-clip switch; the same mechanism as `full_nodb` for v211 / v213 and
      v275), `v372-2.avs` without `spotRemoveMC` and thSAD 900, `sharp\v372.avs` SMDegrain 900 + `UnsharpMaskExpr(500, 5,
      1)`. The test renders (and the ladder's `nodb_d.mp4` as d) can be moved into the working folder.
    - **Applied 2026-12-28** (d891cb13). seiki15 rendered part 1 from the repo master (identical to the test d on all 108
      frames) and checked part 2 / colour / sharp by framemd5 against the V3 renders (5 frames each, identical), then moved
      them in. Previous files: `tests\2026-12-28-v372-v3\prev\`. The same for v275 (`tests\2026-12-27-v275-old\variants\prev\`).
    v263 frame 64 (user): the 2025 frame looks slightly better. It lies in a fast pan over snow (log lines 63-64 "skipped"),
    18 levels brighter than its neighbours; the dust filter replaced 18 % of it with the darker neighbours (a grey slab).
    **User 2026-12-27: frame 64 is kept out of the dust filter** (`257-288\deshake\v263-2.avs`: frame 64 from the d, then
    SMDegrain as the rest; as 2025). Part 2, colour and sharp re-rendered on seiki15 (previous f / rc / r in
    `tests\2026-12-27-flicker-patch\prev\`; `j13_check.txt`): f and rc differ only on frames 61-67, r on 58-70 (the two
    SMDegrain passes, tr = 3); `v263_f064_2025_prev_new.png`: the slab is gone, frame 64 looks like the 2025 one.
    v72 (user, 2026-12-27): frames 5, 6 and 7 need the fix, not only 6. The master corrects the dip with frame-wide hand
    gains (4: off +16; 5-6: off +16, gain x1.5; 7: none), which can't level the brighter right half of frame 6. Test asked
    of seiki15 (`tests\2026-12-27-v72-f5-7`): a tile-local `deflickOverlappedInc` on 4-8 (anchors 4 and 8) instead of / after
    the hand gains, all four stages.
    **Result** (NOTES.md there; `v72_f3-9_strip.png` = 2025 / current / A / B / C, frames 3-9; `compare.avs` = the same,
    frames 0-15). A plain Inc moves its anchors and makes a new step at 8 -> 9, and `toward_darkest = true` never brightens,
    so: A = gains of 5-6 removed + Fwd from 4 (`toward_darkest = false`); B = gains kept + the same Fwd; C = gains kept +
    a ramp: the Fwd from 4 and a backward pass from 8 (`Reverse().deFlickOverlappedFwd(...).Reverse()`, since
    `deFlickOverlappedBck` with `toward_darkest = false` changes nothing: the plugin is causal in that mode; all 159 Bck
    calls in the masters use `true`, which works) merged 3/4, 1/2, 1/4 over 5-7; frames 4 and 8 untouched.
    - r means, frames 3-9: 2025 156.6 / 153.1 / 150.4 / 150.0 / 151.3 / 155.3 / 158.3; current 156.1 / 152.0 / 147.6 /
      146.2 / 149.5 / 155.2 / 159.0; C 160.8 / 158.2 / 157.3 / 157.4 / 158.8 / 161.2 / 162.8 (A, B between). Frame 6, left
      / right half in r: current 134 / 158, C 149 / 166 (2025 139 / 161). Dust filter on 5 / 6 / 7: current 0.5 / 10.3 /
      4.4 %, C 0.6 / 0.7 / 0.3 %.
    - C is clearly the best: 5-7 flattest, frame 6's halves balanced, the patches gone, no step at 7 -> 8. A ~3-level dip
      stays on 4-7; the fall from frame 0 is in 2025 too (camera start). If frame 4 still looks dark: the same ramp
      anchored on 3 and 8.
    - **Applied 2026-12-28** (981ecbbc, 065-096 master, user's unattended go-ahead): variant C. Repo part 1 identical to
      the test d on all 79 frames, the later stages by framemd5; the C renders moved in, previous in `prev\` there.
    v258 frame 4 (5.6 %): user 2026-12-27, keep as is.
  - v372 101-106 (7-10 %): filmed off a TV; its brightness bands give patches on the decoration and the face.
  - v131 22 (21 %): a light-struck frame repaired in pieces (patchwork). **User 2026-12-27: leave it unrepaired** (the
    damage is in the source): `129-160\deshake\v131-2.avs` takes frame 22 from the d, as v263 frame 64; part 2, colour and
    sharp re-rendered on seiki15 (previous files in `tests\2026-12-27-flicker-patch\prev\`, `j16_check.txt`): f and rc differ
    only on frames 19-25, r on 16-28; `v131_f022_2025_prev_new.png`: the light-struck blob whole, as in 2025, without the
    patchwork (edges crisper than 2025: the current sharp stage).
  - v49 14 (10 %): motion, not flicker: a fir branch waved in front of the camera partly removed (motion-guard case, as v172).
    User 2026-12-27: keep as is, it is damage in the source.
  - Real dirt, correctly removed: v404 38 / 46, v132 54. **But 385-411 v404 frame 46 (user, 2026-12-28, full visual
    compare): the new frame looks strange.** B&W, 65 frames, `full.trim(24381, 24445)`, thSAD 300, master Bck 0-1 and
    Inc 36-40 (frame 46 untouched by the master). Asked seiki15 (`tests\2026-12-28-v404-f46`): which stage, what it
    replaced, whether it is dirt or content; options as v263 64 / v131 22 (frame from the d) or interpolation.
    - Result (NOTES.md there; `strip_v404.png`, `j26_stages.txt`, `j26_var_stats.txt`): frame 46 is the only frame that
      shows the woman's head; on 42-45 and 47 a dark object near the lens (a hand or sleeve) covers her. The dust filter took
      her head for one-frame dust (one piece of 81.5k px, box x 1123-1441 / y 192-758 of the d, -68) and pasted the dark
      object of 45 / 47 over it, leaving a jagged white piece of face (black / white outlines after sharp); her dress pattern
      pieces too (+30..47); a few specks on the man's face (-25..-35) were most likely real dust. Not flicker (d mean 109.6),
      not part 1 (0.04 %), not Deshaker. The earlier "real dirt" call was wrong for 46.
    - **Applied** (b816030c, user's unattended go-ahead 2026-12-28): `385-411\deshake\v404-2.avs` takes frame 46 from the
      d (splice, as v263 / v131); part 2, colour and sharp re-rendered on seiki15, f / rc differ on 43-49, r on 40-52. Head
      and hair whole as in 2025 (r frame 46 mean 100.0, 2025 101.2, before 97.7). `compare.avs` = 2025 / previous (`prev\`)
      / new / A2 (the d only in a window over the woman: looks the same).
    All other scanned clips <= 5 %; no master-change clip is held for
    this (v208 only for the blotches).
  - Level-matched filter on every frame (test): partial help only (see above).
  - Fix options, none applied: bright frames levelled in the master (part 1 onwards) or kept out of the dust filter (part 2
    onwards); v372 101-106 without the dust filter; v131 22 replaced / interpolated or left unrepaired; v49 14 by the motion
    guard. The current f / rc / r of these clips contain the patches.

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

### 7. Ski poles broken (v39, v40, v48, 065-096 v71, v75, 097-128 v100, 257-288 v274; user, 2026-12-24 / 27)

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
- **097-128 v100** (user, 2026-12-24) and **257-288 v274** (user, 2026-12-27): ski poles broken as well. Diagnosis by
  seiki15 (2026-12-27, `tests\2026-12-27-v274-poles`, NOTES.md; sheets `event_v274_P2.png`, `crop_v274_B177.png`,
  `crop_v274_WP.png`, `event_v100_A.png` / `_B.png`, `crop_v100_B49.png`, `split_v274.txt`, `cost.txt`):
  - v274 (211 frames, thSAD 400): all damage in frames 166-189. `deScratchMC` (part 1) deletes the boy's dark pole on every
    other frame (172 minor; 177 the whole pole under the glove; 185, 187, 189 upper or middle parts); the dust filter breaks
    it on the frames between (176 minor, 186, 188). `deScratchFilm` hollows out the woman's white pole on 166-176 (core
    replaced: two white edges around a grey centre, 2025 solid; worst 171-172); the dust filter adds to it on 169, 170, 173.
    178: SMDegrain fades the blurred boy's pole (minor). Clearly visible in 13 frames (169-175, 177, 185-189), affected 18.
    The other candidates are intended removals (one-frame scratches and hairs; the film scratch at x about 410 through about
    132-186). Frame 210 (last): blocky dust-filter patches below the coat, worse than 2025 (edge frame, not a pole).
  - v100 (88 frames): only the dust filter. Boy's pole 28-32 (broken 29-31), vertical pole 40 (minor), dark then white pole
    48-50 (49 lower part gone, 50 two long gaps), the pole line along the coat edge on 71 (dashes). Clearly visible in 6
    frames (29-31, 49, 50, 71), affected 10. Part 1 only grains the white pole a little on 7-10. Old damage, the same in 2025:
    the master's `deScratchMask2` (bottom-right hair window) cuts pole pieces on 24 and 30-35.
  - No help from thSAD 300 / 900 (the break is made before SMDegrain), `spotRemoveMC(fsharp = 0)` (v100 28-32 unchanged) or
    whole-frame exclusions: they bring back 100-180 (v274) / 140-400 (v100) dust specks of 20 px or more per frame,
    13-37 short scratches (`deScratchMC` on 172-189), and the x 410 film scratch (`deScratchFilm`, 4000-6700 px per frame).
  - Proposed fix (not rendered): keep the uncleaned picture in small soft-edged windows on the listed frames, in part 2
    (deshaked coordinates, windows in NOTES.md). v274: a second part 1 without the scratch filters, overlaid onto d before
    `spotRemoveMC` (166-176 x 1330-1380 y 680-960; 172 x 680-720 y 560-700; 176-178 x 640-710 y 470-800; 184-190 x 470-545
    y 660-1140), and the patched d again after it on 169-190; about 20 min on seiki15. v100: d overlaid onto the
    `spotRemoveMC` output on 27-33, 39-41, 47-51, 70-72; about 8 min. Optional for v100's old damage: `deScratchMask2` only on
    the frames with the gate hair (67-87; before 67 to be checked), a master change (all stages).
  - **Applied 2026-12-28** (user's unattended go-ahead; NOTES.md there, JOB 27 section):
    - v274 (f077df51): `257-288\deshake\v274n-1.avs` = `v274-1.avs` without `deScratchFilm` / `deScratchMC` (same log and
      geometry) writes `v274nd.mp4` (`render-step.bat <dir> v274n`; not in `render-1.bat`). `v274-2.avs` takes the 4 pole
      rectangles from it before `spotRemoveMC` and keeps them from that input after it on 169-190 (`spotKeepRect`). f / rc
      changed on 163-193, r on 160-196: the woman's white pole solid on 169-175, the boy's pole whole on 187 / 189 and
      visible on 177, as in 2025 (`compare_v274.avs`). Frame 210 left as is: the d frame has dozens of specks; a window
      over the feet only is possible (black specks there, no blocks).
    - v100 (46915db8): the d kept in 4 rectangles after `spotRemoveMC` (27-33 x 1340-1490 y 800-1120; 39-41 x 870-920
      y 790-920; 47-51 x 830-950 y 900-1342; 70-72 x 520-680 y 770-1150). f / rc changed on 24-54 and 67-75, r on 21-57 and
      64-78; the poles on 29, 31, 48 and the coat-edge line on 71 back as in 2025 (`compare_v100.avs`). The gate hair is
      on the whole clip (18, 24, 36, 48, 60, 72; `tests\2026-12-28-job27\v100_hair.png`), so `deScratchMask2` stays and
      its pole gaps on 24 / 30-35 stay, as in 2025.
- **SMDegrain's `dct=1` fades moving dark objects** (2026-12-25, `tests\2026-12-25-adjust\skier`, NOTES.md item 5). 033-064
  v60 156-158: the skier is dark in d, pale in f (p10 of his box 84 / 60 / 41 -> 94 / 72 / 59). Spot removal alone leaves him
  as he is; SMDegrain alone (thSAD 400, `dct=1`, as in part 2) reproduces f. `dct=0` at 400 keeps him (90 / 61 / 40), so does
  `dct=1` at 200 (92 / 64 / 44); `dct=0` at 200 equals d. Also 065-096 v76 5-6 (a ghosted head). Probably part of the faded
  poles. Part 2 and sharp have used `dct=1` since the first 001-032 templates.
  - **A/B 2026-12-27** (seiki15, `tests\2026-12-27-dct`: NOTES.md, `compare.avs` = 9 windows with `dct=1` / `dct=0`
    interleaved, 632 frames, `d_measure.txt`, `crops.png`, `crops_objects.png`). Part 2 rendered from the working d with
    only `dct` changed (v75 keeps thSAD 300), then colour and sharp; the controls with `dct=1` were bit-identical to the
    working files. Windows: v60 (skier), v40, v48, v71, v75, v76, v100, and v15 (still B&W) and v140 (colour) for the grain.
    - Skier, v60 frames 156 / 157 / 158, p10 of his box: f 94 / 72 / 59 -> 91 / 62 / 41 (= d); r 95 / 90 / 42 -> 121 / 82
      / 15 (156 is brighter: the per-frame stretch of the uniform snow frames 153-155, gain ~5). In 158 the skier is solid
      dark with `dct=0`, grey and see-through with `dct=1`.
    - Poles: v71 12 a little darker, v100 45 kept (`dct=1` nearly erases it); v75 24 / 40 and v48 10 the same (the v75 40
      break is the dust filter's); v40 14 (pole removed by part 1) comes back only as a speckled streak. The broken poles are
      part 1's and the dust filter's doing; `dct=0` doesn't repair them.
    - Grain (std of Y minus a 5x5 mean, `dct=1` -> `dct=0`): v60 x1.23, v76 x1.55, v75 x1.85, v71 x1.18, v40 x1.04, v48
      x1.10, v100 x1.25, v140 x1.45; v15 temporal 2.00 -> 2.33, spatial unchanged. Bright snow gets blotchy salt-and-pepper
      grain (amplified by the stretch and the USM), v140's wall gets black dust specks back. Mean |difference| 3-10 levels
      per frame.
    - seiki15's conclusion: a global switch is not worth it. Untested alternatives: `dct=1` with a lower thSAD in the ski
      clips (v75 at 300 cost only x1.02 grain; the skier at `dct=1` / thSAD 200 gave 44 at frame 158), or `dct=0` only on a
      trimmed range (e.g. v60 150-165). Waits for the user's eye check of `compare.avs`.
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
        v152 7.2. Checked 2026-12-27 with the clips left off (first-frame item below): mostly the step is in d already,
        so a master change is needed.
  - No usable picture: v94 5-6 and v74 5-6 (aperture nearly closed; v73 4-5 similar): interpolate from the neighbours or cut.
    v284 0-1, v351 0, v308 0-1: washed / blurred camera-start frames (keep as a flash or cut). v284's start (user
    2026-12-28: updated?) is not in the startfix list (no `head`; master: own levels on 0 and 1, Bck 2-13, Fwd 86+); test
    of `head = 13` and of 0-1 kept + 2-12 from frame 13 asked of seiki15: `tests\2026-12-28-v284-start`.
    - Result (NOTES.md there; `j24_now.txt`, `j24_variants.txt`, `strip_v284.png` = frames 0-14 of d / 2025 r / current r /
      A / B, `compare.avs` = 2025 / current / A / B over 0-20 and 78-87). Skipped by the selection because `select.py`
      proposes a head only for a deflicker range starting at frame 0 (and E, built to catch jumps, misses a smooth fade).
      d drifts only 6 levels on 2-13 (109 -> 103), but the per-frame stretch turns it into a 32-level fade in r (133 -> 100;
      2025 138 -> 102, the same), frames 2-8 washed out (white shirt, light face). Frame 0 is posterised flat grey in d (+31
      over its neighbours) and the stretch makes a white flash of it (rc +55). The end (78-87) is level in every stage.
    - A (`head = 13`): r frame 0 135.1 (E 27.5, was 44.8), 1 113.5 (E 4.9, was 14.8), 2-13 108.9 -> 100.4 (the drift of
      d); rc differs only on 0-11, r on 0-14. B (0-1 own points): keeps the flash (frame 0 E 55.5) and enlarges the step
      1 -> 2 (138 -> 113). seiki15 picks A; the test renders are what the edited script gives (can be moved into the
      working folder). Frame 0 stays a broken camera-start frame in every variant; only a cut removes it (start at 14658,
      pass-1 log one line shorter, parts 1-2 onwards).
    - **Applied 2026-12-28** (d891cb13): A's rc / r moved in after a framemd5 check of the repo scripts; previous in
      `prev\` there.
    v411 is blank film with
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
  - **Analysed 2026-12-27** (seiki15, `tests\2026-12-27-colour-first-frames`: NOTES.md with the reviewed table,
    `f_result.tsv` / `.json` with the automatic classes, `strips\vNNN.png` = d / 2025 / now for every clip that isn't fine,
    `f_analyze.py`; no repo edits). Those 24, the 23 left off or reverted and the 10 worst left (57 clips): frames 0-8
    against 9-12, dev = max(|E|, |dU|, |dV|), in the current r, in d and in the 2025 r. Where r is off it is the luma
    almost everywhere (dU / dV within 3): exposure, not white balance. 2025 vs now mostly within 2 (2025 better: v186
    v252 v214 v234 v235 v257 v155; now better: v132 v152 v192).
    - Fine (12): v135 v168 v196 v211 v213 v225 v229 v237 v246 v247 v254 v258.
    - Colour stage is enough (5; d is level, r ramps). Partial head test, D in rc: v164 head 6 8.6 -> 1.6, v166 head 6
      7.7 -> 2.0 (both have Bck 0-4 already; but see below: their problem is the last frame), v215 head 1 5.7 -> 3.4, v257 head 2 12.0 -> 2.3 (double AutoLevels chain,
      slow). v252: head 1 with its frame-0 split kept 14.3 -> 10.7; with the split removed (one `s8_autoLevelsCF(head = 1)`
      instead of `trim(0, -1)` + `trim(1, 0)`) plus head 1 in `AdjustColorF` 3.6 (2025: 2.6; `t_v252_nosplit.py` / `.txt`).
    - Master change (36): v132 v138 v140 v141 v146 v152 v154 v156 v157 v158 v160 v169 v173 v175 v177 v186 v187 v188 v189
      v191 v192 v193 v195 v198 v199 v201 v204 v205 v206 v207 v208 v214 v232 v234 v236 v250. The common case: the plain
      `deflickOverlapped` on 0-1 leaves d's frames 0-2 4-11 levels brighter than frame 3 on (frame 1 often the brightest),
      and the colour stage amplifies that 1.5-2.7x. Proposed `deflickOverlappedBck` 0-3 (0-2 where d's frame 2 is level),
      per clip in the NOTES table. Without a range now: v158 Bck 0-3 (frame 0 strongly overexposed), v173 v186 v208 v214
      Bck 0-1, v187 v188 Bck 0-3, v132 Bck 0-1 (weak, D 4.5). Special: v250 Inc 1-3 (frame 2 alone is dark), v152 frame 0
      hazy plus a dip at 3-4 (Inc ~2-5), v154 a pan at the start (Bck 0-2 at most). Cost: 1573 frames, all four stages,
      about 5.2 h on seiki15.
    - Cut candidates (user's call): v155 0-1 (washed whip pan at the camera start), v235 0 (a frame of another shot: church
      tower, bright sky), v151 0 (hazy, blurred; d only +4 in the tile means, r +11). Leave: v256 0-1 (720p donor frames, r
      as in 2025).
    - **User 2026-12-27: in v164 and v166 the last frame differs, not the first.** They are 15 and 18 frames long, so
      the analysis's reference frames 9-12 sit at their end and frames 13+ were not measured; the master treats only the
      start. Probable mechanism: `s8_autoLevelsCF(filterRadius = 9)` averages each frame's levels over ±9 frames clamped
      to the clip (not to `head` .. `tail`), so a bad last frame pulls the levels of frames ~4 on but not 0-3, which looked
      like a ramp at the start; `head = 6` only copied the pulled levels. Asked seiki15 (`tests\2026-12-27-colour-last-frames`):
      per-frame numbers for both clips, tests of a colour-stage `tail` with the averaging window clamped to `head` ..
      `tail` and of a master `deflickOverlappedFwd`, and a scan of all colour clip ends (short clips: start class
      re-checked).
    - **Done 2026-12-27** (`tests\2026-12-27-colour-last-frames`: NOTES.md, `j3_ends2.tsv`, `j3_carry.tsv`, `j3_eval.txt`,
      `compare.avs` = whole clips, current / 2025 / 5 variants interleaved, `strips\`).
      - v164 / v166: the last-frame step is in the film (camera stop; v164 frame 14 raw 105 -> 117, E in d 14.1, r 9.3,
        2025 r 8.8; v166 d 8.3, r 5.2). Its own lo / hi are normal. The averaging carries the START frames instead: frames
        0-4 (overexposed camera start, levelled by the Bck in tile means) keep raised black points (lo 41-47 against ~21),
        and every window up to frame 13 holds them (frames 5-11 up to 3.3 darker). The start in r (E +5.0 / +4.2) is
        GamMac's own analysis of frames 0-2 (+14 over d), so head 6 is right there. Also: d frames 0-5 are ~12 below 7-13;
        the master's Bck anchors on frame 4, the darkest of a dip in the scan.
      - Tests, D in r (start 0-5 / last frame), v164: current 5.0 / 9.3; colour `tail` with the window clamped 5.0 / 10.0;
        head 6 + tail clamped 1.1 / 8.9, with the repo window 1.1 / 7.6; master Fwd 13-14 5.1 / 3.8; master Fwd + head +
        tail clamped 1.1 / 1.2. v166: 4.2 / 5.2 -> 1.2 / 1.1 with all three. With head set, the clamp matters: with the
        repo window, frames 6-15 average the now darker frames 0-5 (middle ~4 brighter).
      - Proposed for both: master `vNNN.trim(0, t - 1) + vNNN.trim(t, 0).deflickOverlappedFwd(step = 200, toward_darkest =
        true, right2left = false)`, t = 13 / 16; colour head 6 + tail t; the clamp.
      - **End scan, 126 colour clips:** 95 fine, 12 very short (<= 6 frames). Fwd on the last 2 frames (camera stop, last
        frame brighter): v142 23-24, v147 34-35, v164 13-14, v166 16-17, v177 51-52, v185 77-78, v218 36-37, v220 2-4,
        v229 37-38, v232 95-96 and v252 89-90 (split blocks), v233 23-24 (521 frames, ~1.7 h all four stages). Cut: v207
        47, v231 41, v236 15 = torn splice frames, the bottom third from another shot; v161 25 (or 24-25), the start of a
        whip pan (+15.9 in d), user's call. Colour stage: v234 frames 6-8 darker in r only (GamMac), tail 5 untested.
        Leave: v153 v154 (pans), v159 (8 frames). 2025 was better at the end in v177, v207, v236 (most likely the plugin's
        scene detection).
      - Short clips, start re-checked with an end-free reference: as in the first-frame analysis, plus v194 and v179 (head
        3: the head frame is itself a GamMac outlier, rc - d +21 on 0-3; move head to ~5, untested; user 2026-12-27: v179's
        first frames are inconsistent in the 2025 and the current render alike, quick test asked of seiki15 in
        `tests\2026-12-27-v179-start`: later colour head, master Bck 0-4 / 0-5; the user also flags the starts of v167 (same
        set-up: Bck 0-3, head 3; tested there too). **Result** (NOTES.md there; `compare.avs` = 2025 / current / all
        variants, v179 0-7 then v167 0-11; `v179_strip.png`, `v167_strip.png`; D = max dev over the start, dev =
        max(|E|, |dU|, |dV|) of r): v179 (8 frames) 2025 6.1, current 4.0; a later head or Bck 0-4 / 0-5 alone make it
        worse (5.0-6.6), because its last frame is a camera-stop frame, +10 in d; master Bck 0-5 + `trim(6, 0).
        deflickOverlappedFwd(step = 200, toward_darkest = true)` with head 5 / tail 6: 3.2 (frame 7 E in d 10.3 -> 2.0, the
        start ramp -9 -> -3, 2025 -12). v167 2025 7.5, current 3.0, colour head 5 only: 1.4 (frames 15+ unchanged within
        0.3). `clamp` makes both darker (v167 frames 0-11 up to 12, v179 the whole clip 5-7: shorter than the window), not
        recommended here. Proposal: v179 master Bck 0-5 + Fwd 6-7, head 5 / tail 6 in `AdjustColorF` and
        `s8_autoLevelsCF` (all four stages); v167 head 5 in both calls (colour and sharp). Waits for the user's decisions
        after the full compare. v187's start (hand gains on frames 0-6, no deflicker, no head) is
        also visible by eye (user); it stays with the first-frame analysis's Bck 0-3 in the batch. v190 (user 2026-12-27:
        inconsistent over all frames; 9 frames): the master gives almost every frame its own hand correction (frame 0
        raw, 1 gain +12, 2 / 3-6 / 7-8 `autolevels` with gamma 1.5 / 1.9 / 1.5 plus off / gain, then `deflickOverlapped`
        0-1), and the colour stage's GamMac and levels follow each frame (head 2). Possible fix: one consistent treatment
        in the master (a deflicker over the clip instead of per-range curves) and, for so short a clip, GamMac and levels
        locked to one frame (`head` = `tail` = k, with the clamp). Not tested), v224 (no head: head
        ~4-5), v150 (d 0-1 +4.5: Bck 0-2).
      - **The averaging window** (`s8_autoLevelsCF`, ±9 frames clamped to the clip, not to `head` .. `tail`): 30 of 108
        probed clips carry >= 2 levels, almost all from the start frames into the next ~6 (v211 +9.1, v228 -8.0, v225 +7.8,
        v233 -6.8, v215 / v171 +5.0, ...; end-driven only v211, v241, v212). Clamping it to `head` .. `tail` fixes the
        clips that have a head (v171 v217 v190 v170 v179 -> ~0, v167 1.4; v193 worse, -2.4 -> -4.1); clips without head /
        tail need them as well. The B&W `head` / `tail` calls all use `filterRadius = 0`, so the clamp changes only the
        colour clips with head / tail (colour and sharp re-rendered).
      - **Plan** (proposed 2026-12-27; user: run it after their old / new inspection past v160 is finished): one batch on
        seiki15 with the clamp, the master Bck / Fwd ranges of both scans, the colour `head` / `tail` changes; each change
        kept only where r measurably improves, old files in `prev\`, an old / new compare script; about 8-9 h. Cuts: no
        decision yet (asked 2026-12-27, none chosen).
        - 2026-12-27 (user, after inspecting up to v224): `clamp` added to `s8_autoLevelsF` / `s8_autoLevelsCF` (default
          off, see CLAUDE.md). seiki15 renders the master changes of v129-v224 now, deshake parts 1 and 2 only
          (`tests\2026-12-27-master-ends`, kept where d gets >= 2 better); colour and sharp wait for the matrix decision
          (v191, v209-v213, `tests\2026-12-27-old-look`).
      - **Colour batch result** (seiki15, JOB 28 B, 2026-12-29; user 2026-12-28: "please do as much as possible
        unattended"; 901f2690..a256db9d; `tests\2026-12-28-colour-batch`: NOTES.md, `b_report.txt` = per-clip table with D
        in r previous -> new, `compare.avs` = all 55 changed clips, previous r from `prev\` / new r interleaved and labelled
        over the changed frames, 1082 frames, `compare_NNN-MMM.avs` per bundle, `b_strip.png` = frames 0-5 of v175 v191
        v199 v179 v138, previous over new; the previous d / f / rc / r of every re-rendered clip in `prev\`, the masters
        before the batch in `masters_orig\`). Scope: the colour clips v129-v258 and the posterised clips (blotches item
        above), after the user's full compare.
        - Masters (kept where d got >= 2 better without a new step): `deflickOverlappedBck` at the start of v138 v140 v141
          v146 v150 v154 v156 v157 v158 v160 v169 v173 v175 v177 v186 v187 v188 v189 v191 v192 v193 v195 v198 v199 v201
          v204 v205 v206 v207 v236 (v187: after its hand gains, which stay); a reversed Fwd (darker first frames) on v132
          v208 v214; Fwd on the last frames of v142 v147 v164 v166 v177 v185 v220 v229 v232 v233 v252; v179 Bck 0-5 + Fwd
          6-7; inside a clip v152 2-5 (kept by judgment: the evaluation flags its anchors, which don't change) and v250 Inc
          1-3. Not kept: v218 end (4.6 -> 3.9), v232 and v234 starts (tilts, hazy rc).
        - `full_nodb`: v104 v105 v107 v190 v211 v213 (P in r -> 0; v104 / v105 / v107 get their 2025 low point back in rc).
          Not kept: v94 and v237 (no clear P drop), v208 (P worse). v190's "one consistent treatment" in the master was
          rejected (tile flicker 0.6 -> 3.1): v190 is plain `full_nodb`. v212 left as is.
        - Colour stage (chosen in rc, then checked alone in r: the committed colour script on the new f through sharp
          against the new r; `b_rsh.py` / `b_rsh.txt`). Kept (>= 2 better in r): `head` (h) with `clamp` (c) in both calls
          v132 h1c, v140 h4c, v141 h4c, v156 h3c, v173 h3c, v186 h1c, v187 h4c, v189 h3c, v195 h3c, v201 h3c, v205 h4c,
          v206 h3c (tail 20 stays), v207 h3c; without clamp v157 h3, v188 h3, v257 h2; `AdjustColorF` only v192 h3, v234
          tail 5. v167 h5 and v179 h5 / t6 as specified (in r v167 +1.5; v179 start +0.7, end -3.5 on weak 8-frame
          references; the alternative is v179 with the master change only).
        - Unsplit + `head` (beyond the plan's v252 item): v138, v158, v175, v191 (`ana` kept), v199. With the master
          levelling the start, the 2025 scene split kept frame 0's own stretch and got worse; one `s8_autoLevelsCF` with
          `head` gives 4-9 better in r. Each block's comment names the 2025 scenes, so each can be reverted alone.
        - Reverted to the previous colour script after the r check (their master changes stay; re-rendered): v160, v164,
          v177, v198, v215 (back to its previous render, frame-identical), v233, v252 (split removed + head 1 doesn't pass:
          start -0.7, end +0.1). v166 kept its colour script (master Fwd only).
        - D in r, previous -> new, e.g. v138 37.0 -> 24.6, v140 21.9 -> 6.1, v141 21.3 -> 3.7, v146 20.4 -> 7.6, v158
          36.3 -> 16.4, v187 33.2 -> 5.9, v205 14.2 -> 2.0, v234 end 32.8 -> 25.3, v233 end 8.1 -> 1.8. Every clip got
          better except v132 6.4 -> 7.7 (its master part made r worse while d got 4.9 -> 1.0; small, judge by eye).
        - **Side effect, black level at the start** (not in D, which uses tile medians = mid-tones; NOTES.md "Black level
          at the clip starts", per-frame 2 % luma point): a bump on the ~6 frames after the anchor, 25-40 where the
          previous r, 2025 and the clip's later frames have 16-23: v138, v158, v173, v177, v189, v191, v192, v193, v198,
          v201. Crushed first frames in v158 (7-14) and v191 (8-15; 2025 24-26). Two short clips lifted as a whole: v175
          (6 frames) 17-19 -> 17-39, v188 (8 frames) 16-18 -> 25-33. Mostly from the master change: the levelled
          camera-start frames no longer pull the ±9-frame stretch average of their neighbours, so clips with only the
          master change show it too; `clamp` alone doesn't prevent it. The mid-tone flash the batch was for (D 20-40) is
          gone and is far more visible. Possible fix in the colour stage: a low point for frames k .. k+9 that doesn't
          average in the levelled frames, or a black-level match to the later frames. seiki15 proposes that the user look
          at v175, v188, v191, v158, v198 first; a test of such a fix on those clips is queued after JOB 28 C (JOB 29 B,
          test only).
        - **Cause** (seiki15): in `s8_autoLevelsCF` `head` only moves the window centre for the frames before it. Without
          `clamp`, frames k .. k+9 still average in the levelled frames' own points; the Bck darkened those frames, so
          the averaged low point drops and the blacks lift. The smaller bump of the clamped clips looks like exposure still
          settling past the anchor.
        - **Test** (seiki15, JOB 29 B, 2026-12-29; test only, nothing applied; `tests\2026-12-29-start-black`: NOTES.md,
          `j29b.txt` / `.json`, `compare.avs` = first 15 frames per clip, 2025 / current / c / b / cb interleaved, 340
          frames; `sb_functions.avs`). Variants: c = `head` + `clamp` in `s8_autoLevelsCF` (v198 also `head = 3` in
          `AdjustColorF`); b = current + `sb_blackMatchCF` after the stretch: a toe (luma >= 100 and chroma unchanged)
          moves each frame's 2 % luma point to a reference, in long clips frames 0 .. k+9 to the mean of k+10 .. k+19, in
          short clips frames 0 .. k-1 to k .. n-1; cb = both (v201 has the clamp already: cb only). 2 % luma point in r,
          frames 0-14:

          | clip | 2025 | current | c | b | cb |
          |------|------|---------|---|---|----|
          | v175 (6 fr.) | 24 flat | 17 -> 39 ramp | 9 -> 17 | 45-47 | 22-24 |
          | v188 (8 fr.) | 19-22 | 25-33, bump at k = 3 | 17-24 | 30-34 (frame 3 stays) | 17-25 |
          | v191 | 26 -> 19 | 8-19 on 0-3, 26-31 on 4-10 | bump 24 | 9-16, then 16-18 | 7-15, then 17-18 |
          | v158 | 24 -> 18 | 7-17, then 23-27 on 4-7 | bump 23 | 10-15, then 18-19 | 10-15, then 17-19 |
          | v198 | 35 -> 18 -> 23 | 34-40 on 0-5 | 31-39 | 18-20 flat | 19-20 flat |
          | v201 | 46 -> 24 | 44-45 on 0-3 | - | - | 20-26 flat |

          - b and cb remove the bump in all six clips; the start settles at the later frames' level. c alone only
            reduces it (v191 31 -> 24, v158 27 -> 23, v188 33 -> 24), hardly changes v198, and deepens the whole of the
            short v175 (cb lands at 22-24, the 2025 level).
          - The mid-tone flash stays gone. D at the start, 2025 / current / c / b / cb: v175 5.0 / 4.1 / 4.9 / 5.8 / 5.7;
            v188 13.8 / 9.2 / 9.4 / 9.2 / 9.4; v191 4.3 / 2.6 / 3.0 / 2.8 / 2.0; v158 36.2 / 16.4 / 17.3 / 19.1 / 18.5;
            v198 11.4 / 12.3 / 11.8 / 12.7 / 14.2; v201 12.5 / 7.1 / - / - / 2.9.
          - The crushed first frames stay in every variant. v191's rc frames 0-3 are not clipped (2 % point 17-18,
            nothing <= 16), but r has its 2 % point at 0 on frames 0-1 and 7-9 % <= 16 (2025 2 %): the sharp stage
            (SMDegrain + `UnsharpMaskPreF(500)` on a dark frame with bright parts) crushes them. v158's rc is clipped on
            0-3 (9 / 7 / 5 / 3 % <= 16); b and cb remove that, but r frame 0 keeps 5 % (2025 1 %). A separate fix
            (a lower low point before `head`, or a weaker sharp stage on those frames); not tested.
          - The sharp stage spreads the toe 3 frames further (SMDegrain tr = 3; v175 b r frames 4-5 38 -> 47).
          - `sb_blackMatchCF` is a ScriptClip reading 10 reference frames per toe frame through the whole colour chain
            (35-frame rc 250-870 s against 50-85 s). Applied for real, the reference would be measured once and written
            into the block as a number.
          - Ready if the user sees the bump: cb (b where a clip has no clamp).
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
- **To judge on the TV:** matrix option A (601 -> 709 for colour film). Checked on the computer screen 2026-12-27 (user, VirtualDub
  with `tests\2026-12-23-render-129-160\compare.avs`; seiki15's measurement in CLAUDE.md): the 2025 reds, shown as 709, are
  brighter and more saturated; the new ones are the faithful ones, the red / orange tint shifts only slightly. Also the
  AutoLevels scene splits of 15 colour blocks (CLAUDE.md table) plus the three left unsplit (v152, v207, v236, at most 1.1
  levels).
- **161-192 v191: the 2025 brightness and colour look better** (user, 2026-12-27, by eye in the old / new compare). 46
  frames; master: `deflickOverlapped` 0-1; colour: AutoLevels split 0 | 1-45 (the 2025 scene detection), hand offsets
  `s8_offsetUVF(-8, -4)` after GamMac. Not measured yet. Candidates:
  - the hand offsets were set by eye on the 2025 output (601 numbers shown as 709). Applied in 601 terms and converted
    exactly, they now shift a grey by R -6.4 / G +6.4 / B -16.1 instead of the R -7.2 / G +3.8 / B -16.9 seen in 2025:
    2.6 levels greener. Applying the same offsets after `ConvertYUVMatrixF` (in 709 terms) would give exactly the shift
    the user tuned, and keep the faithful matrix for the rest (49 blocks have such offsets);
  - the matrix itself: warm tones were shown brighter and more saturated in 2025 (R +4..+8);
  - the start (the split frame 0; v191 got worse with `head` in the colour selection, 15.0 -> 19.1).
- **193-224 v209: the 2025 tint looks better** (user, 2026-12-27). 33 frames; master: fixed `autolevels` (output_high 235)
  and `deflickOverlapped(radius = 9)` on 0-7. Colour: `b_expr` (blue > 1.1 R and > 1.1 G -> blue = (R + G) / 2, against a
  blue cast), sat 1.9, chroma curves `ex_u` / `ex_v` (U / V - 128 times the ratio of curved to linear luma, up to 3, with
  a strong shadow lift G0 = 1 / 2.9), per-frame levels (`filterRadius = 0`), offsets (-2, +2), and since 2026-12-26
  `head = 8`. Not measured yet. Candidates:
  - the matrix: with sat 1.9 and chroma up to x3 in the shadows the colours are very saturated, where 601 shown as 709
    (2025) and the exact conversion differ most (up to 39 levels in G on saturated synthetic colours);
  - `head = 8` (the tint of frames 0-7 now comes from GamMac's analysis of frame 8);
  - the float chain at the `b_expr` threshold and through the chroma curves (8-bit check: 6-10 levels, 23 on 1 % of
    the pixels);
  - the offsets (about 1 level). v210-v213 have the same `b_expr` and chroma curves.
  - **v210 the same** (user, 2026-12-27). Same colour settings as v209 (sat 1.9, the same curve, offsets -2 / +2), but no
    `head` and levels averaged over ±9: so `head` is not the cause, which leaves the matrix and the float chain.
  - **v211: brightness and colour, the 2025 render is better** (user, 2026-12-27). Same `b_expr` and chroma curves, no hand
    offsets, no `head`; the clip-end scan found its averaging carry the largest (+9.1). **v212 the same** (user): same
    settings, no offsets, no `head`, carry -4.1 (from its end). **v213 the same** (user): sat 2.9, offsets (0, -2), no
    `head`. So the whole v209-v213 group (`b_expr` + chroma curves) looks better in 2025 to the user.
  - Suspected first: the matrix (the per-clip values were set by eye in 2025 on 601 numbers shown as 709). **Not the
    cause** (seiki15, `tests\2026-12-27-old-look`: NOTES.md, `compare.avs` = 2025 / current / current shown as 2025
    (709 -> 601 numbers = option B), 639 frames, `j6_*.txt`; no renders):
    - current vs option B: 0-3 levels in most regions, up to 7 in saturated colours. Both are brighter than 2025: frame Y
      +5..+10, neutral +4..+7, shadows +4..+20 (v211 38 -> 58); chroma means within 1-2.
    - The colour parameters are the 2025 ones (git 5d4caf25 / d631d684; only 220 -> 219). The f is practically the same
      (mean |dY| 0.9-1.5 per pixel; v211 / v213 3-5, bottom rows 9 / 4 darker, 0.3 % point 15 / 13 lower). Yet the mean
      Y of rc is +6.3 (v191), +7.1 (v209), +8.7 (v210), +13.6 (v211), +7.8 (v212), +15.6 (v213) above 2025, the 10 %
      point +4..+31.
    - Pipe tests of the current colour script: with the 2025 f it lands on 2025 (mean Y -1.1..0, v210 -3.0): the float
      port is fine. With the current f shown as 601: still +5.0..+14.2; with `s8_q8`: +3.7..+21.9. So the f makes the
      difference.
    - Mechanism: on the current f GamMac's per-channel 0.4 % points (`lo_th = hi_th = 0.004`) are 2-12 levels lower (v211
      R 13.3 -> 1.2, B 9.5 -> 1.2) and the 99.6 % points 2.5-3.5 higher, so it stretches differently (means +1.5..+4.4).
      The steep shadow lift (G0 = 1 / 2.9 in v209-v212) and the levels make that +6..+16 in the mean, up to +31 at the 10 %
      point.
    - Suspects for what moved the tails: `spotRemoveMC` (new in 2026; the specks it removes sat in the tails), SMDegrain
      at thSAD 400 instead of 900, in v211 / v213 the darker bottom rows. Test: the same pipe test fed with the current d,
      and with d + SMDegrain without `spotRemoveMC` (v191, v211).
    - **Pipe tests 2026-12-27** (NOTES.md section "JOB 6b", `j6b_*.txt`, `f6b\`). rc against 2025, mean Y / 10 % point:
      current f v191 +6.3 / +4.4, v211 +13.6 / +29.7, v213 +15.6 / +31.5. Neither the dust filter (d + `spotRemoveMC`
      without SMDegrain ≈ d; with it ≈ f), nor thSAD 900 vs 400, nor 8-bit rounding explains it.
      - v191 (and most likely v209, v210, v212, whose f is as close to 2025): the grain level of the colour stage's input.
        Without SMDegrain it lands on 2025 (d: +0.5 / -1.8). 2025 had SMDegrain too, but its f was a lossy x265 crf-12
        tune-grain encode (19 MB against 197 MB lossless now) whose codec noise put fine detail back: mean |Y - box3| 2025
        f 1.27, current f 0.59, d 1.48; the current f re-encoded the 2025 way gives +2.1. GamMac's correction reacts to the
        fine noise (the corrected output's tails move, e.g. v191 B low 8-11 for grainy input, 5 for smooth), and the steep
        lift + levels amplify it about 4x. **GamMac analysing the d while correcting the f** (test copy `AdjustColorFx`,
        bit-identical to `AdjustColorF` without the analysis clip) lands v191 at +1.3 / -2.2.
      - v211 / v213: a real defect from the master. The current d already has black blotches with hard edges in the dark
        wall / foreground, where the 2025 f has plain grain. `deblockJpeg` (new) flattens the scan's dark areas, and the
        block's 8-bit stretch on frames 1+ (`autolevels(gamma = 1.5..1.9).colorYUV(off_y = 10, gain_y = -40)`, v213 gamma
        1.5 / 1.7) posterises them. Without `deblockJpeg` the same block gives clean grain (`v211_deblock_f16.png`,
        `v211_blotch_f16.png`). The blotches are the dark tail (0.3 % point 23 against 37) that lifts rc; GamMac on the d
        helps only partly (+8.4 / +19.8), because the d has them.
      - **Other clips at risk** (`j6b_scan_blocks.txt`): 98 master clip blocks stretch levels in 8 bit after `deblockJpeg`,
        mostly mildly (offsets, gains of 4-10 %). Strong: gamma 1.5-2.5 (v94 up to 7.7, v103-v107, v187, v190, v211, v213,
        v237) and large gains (v208 gain_y 1200, v74 512, v255 / v256 240-256). Includes rendered B&W clips. Their dark
        areas need a look for the same blotches.
      - **Checked 2026-12-27** (`tests\2026-12-27-blotches`, NOTES.md, crops `vNNN_poster_fNNN.png`; no renders). Metric P =
        share of dark 32x32 tiles whose histogram is a few separated levels with gaps (grain fills the gaps); v211 41.8 %,
        v213 19.3 %, controls v191 0.5 %, v212 0.2 %, the 2025 f 0.0-0.6 % everywhere. Posterised in d (P mean / worst,
        frames): v211 41.8 / 74 % (1-31), v190 39.9 / 82 % (2-8; the user's "all frames" finding), v213 19.3 / 65 % (1-28),
        v208 18.1 / 53 % (0; gain_y 1200), v94 8.5 / 74 % (4-5), v107 7.6 / 92 % (0), v237 4.2 / 49 % (0), v104 2.0 / 34 %
        (4), v105 1.1 / 17 % (4-5). Clean (<= 0.8 %): v43 v72 v73 v74 v76 v103 v106 v187 v255 v256 v199 v215 v132 v194. In
        r the level combs are softened (P <= 1.2 %), but the patch shapes stay visible. v208 is held out of the master-change
        renders until the fix is chosen.
      - **Master-fix test on v211 / v213** (seiki15, `tests\2026-12-27-blotches\fix\`, section "Master-fix test" in the
        NOTES.md above it; crops `v211_fix_f022.png`, `v213_fix_f028.png` = d, d darks x3, rc incl. 2025; `fix\compare.avs`
        = rc 2025 / current / V1-V3, v211 then v213). Replicas of the blocks are bit-exact against the master. V1 =
        `deblockJpeg` as now (SmoothD2 is 8-bit only), dequantised (each pixel towards a local mean by <= 0.5) and the
        stretch in float; V2 = no `deblockJpeg` in the block; V3 = `deblockJpeg` + fine noise (AddGrainC var 0.5) before
        the 8-bit stretch. P d (mean / worst) | P rc | rc mean / 10 % point against 2025:
        v211 current 41.8 / 74.0 | 1.9 | +10.8 / +21.4; V1 0.5 / 1.6 | 0.2 | +5.6 / +11.3; V2 0.0 / 0.0 | 0.0 | -1.5 / -2.9;
        V3 0.0 / 0.3 | 0.0 | -0.3 / -0.2. v213 current 19.3 / 65.2 | 0.1 | +13.3 / +24.9; V1 0.2 / 0.6 | 0.1 | +11.1 /
        +20.3; V2 0.7 / 10.7 | 0.0 | -0.1 / -2.3; V3 3.7 / 54.8 | 0.1 | +2.2 / +2.9 (V2 / V3's worst = the clip's last
        frame, grain-filled). V1 keeps the blotch shapes as soft dark patches and the shadows too bright; V3 hides the edges
        in d, but the pattern shows through again in rc after the shadow lift; **V2 has grain like 2025, no patches, and
        lands within 3 of 2025 without `ana`** (the current rc is 11-13 brighter: the GamMac / smooth-input effect).
        Proposed master change: keep the scan before the deblock (`full_nodb`, just before `full = full.deblockJpeg()`) and
        cut the strongly stretched blocks from it: v211, v213, probably the other posterised clips v190, v208, v94, v107,
        v104, v105, v237; then parts 1-2, colour and sharp of those clips.
      - Fix ideas (user's call): colour stage, GamMac analysing the d (or a grain-added copy of the f); master, the strong
        stretches done after a high-bit-depth `deblockJpeg` / in float, or without `deblockJpeg` for those clips (parts 1-2
        again).
      - **User 2026-12-27: GamMac analyses the d in v191, v209, v210, v212** (`AdjustColorF(ana = vNNNa, ...)`, see
        CLAUDE.md), only the clips where the user preferred 2025. Colour and sharp re-rendered on seiki15; v191 after its
        master change (Bck at the start) so it renders once. v211 / v213 wait for the master fix of the blotches.
      - **Rendered 2026-12-27** (seiki15, NOTES.md "JOB 11", `j11_stats.txt`; old rc / r in `tests\2026-12-27-old-look\prev\`;
        `compare.avs` with `mode = "job11"` = 2025 / previous / new r of the three). The repo's `AdjustColorF(ana = d)` is
        identical to the test copy on all 46 frames of v191. rc luma, new minus 2025 (0.3 / 10 / 50 / 90 / 99.7 %, mean):
        v209 -3.0 / -0.9 / +3.2 / +0.1 / +0.2, mean -0.4; v210 -5.2 / +1.3 / +2.5 / +2.6 / +1.7, mean +2.0: both back at
        2025 (previous render: mean +7.5 / +6.6 above). v212 -3.0 / +8.7 / +11.0 / +9.7 / +3.0, mean +9.4: the shadows are
        fixed (10 % point +19.0 -> +8.7) but the mids and highlights got brighter (+3..+6 -> +10..+11). v212 is a bright
        scene: in the d GamMac's 99.6 % input point is 3-4 levels higher (grain and specks that the dust filter and SMDegrain
        remove later), so its output tops out at 240 instead of 244-247 and the per-frame levels lift the mids. For the user
        to judge; cheap options if needed: analyse d + SMDegrain without the dust filter, or a larger `hi_th` for the
        analysis.
    - Ways back to the 2025 look (user's choice): retune these clips, let GamMac analyse a less filtered copy (`AdjustColorF`
      already analyses only the top frame of its stack, which could come from another clip), or larger `lo_th` / `hi_th`.
- **257-288 v275 (B&W): "old is basically better"** (user, 2026-12-27; aspect not said). **User 2026-12-28, in the full
  visual compare: the 2025 render is completely better** (whole clip). Closest variant: V3 below (no dust filter, thSAD 900,
  2025-style sharp, part 1 without `deblockJpeg`), which reproduces 2025; not applied yet. 53 frames; master: fixed
  `autolevels` (input_low 8, output_high 235), no deflicker; colour: per-frame stretch (`filterRadius = 0`) + X 1.5 / Y 1.5;
  thSAD 400 (2025: 900). Possible: the dust filter moving the 0.3 % / 99.7 % stretch points (as GamMac's tails in v191 /
  v209-v213), or less smoothing (thSAD). Asked seiki15 (`tests\2026-12-27-v275-old`): levels, grain, removed objects, pipe
  tests, compare.avs.
  - Result: the dust filter patches the bright frames of the flicker (item 5a). Levels: the colour stage is not the cause
    (the current script on the 2025 f gives the 2025 rc ±0.3). rc against 2025 (mean / 10 % / 90 %): current -7.2 / -8.4 /
    -13.9; d + SMDegrain 900 without the dust filter -3.2 / -8.7 / -0.6 and its per-frame pattern follows 2025, so thSAD 900
    matters here (+3 mean, +13 at the 90 % point). The darker shadows (10 % point -6..-9) come from the d, not isolated. Grain
    (std of Y - box5) r flat x0.70, textured x0.91: the general 2026 look (`deblockJpeg`, lossless f, pre500). A whole-clip
    deflicker before the dust filter is no fix (flattened tones, drift 87 -> 127). Likely fix for v275: no `spotRemoveMC` (or
    the flicker removed before it) and thSAD 900.
  - User 2026-12-27: the whole 2025 render is better, not only frame 13. Full-clip test variants asked of seiki15
    (`tests\2026-12-27-v275-old\variants`): V1 no dust filter + thSAD 900 (part 2 and sharp), V2 + the 2025-style sharp
    (plain USM 500, threshold 1), V3 + part 1 without `deblockJpeg`; compare.avs with 2025 / current / V1-V3.
    **Result** (NOTES.md there; `v275_strip_f12-14_26.png` = 2025 / current / V1-V3, frames 12-14 and 26; `compare.avs` =
    all five, whole clip). r mean / 10 % / 90 % (difference to 2025) | grain flat / textured (ratio) | detail:
    2025 106.6 / 33.4 / 183.1 | 3.33 / 5.56 | 2.25; current -8.2 / -9.3 / -13.0 | x0.70 / x0.91 | 1.47;
    V1 -4.6 / -9.5 / -2.4 | x0.64 / x0.78 | 1.37; V2 -3.3 / -9.2 / -1.0 | x0.73 / x0.96 | 1.84;
    V3 -0.7 / -1.2 / -0.8 | x1.00 / x0.99 | 2.12. **V3 reproduces the 2025 render.**
    - **Applied 2026-12-28** (d891cb13, user: "2025 is completely better"): V3 in the scripts, the renders moved in after
      framemd5 checks (see v372 in item 5a).
    - No dust filter + 900: the highlights come back (90 % point -13.0 -> -2.4), the sky patches of 13-14 are gone.
    - 2025 USM: detail 1.37 -> 1.84, textured grain x0.78 -> x0.96.
    - No `deblockJpeg`: the shadows come back (10 % point -9.2 -> -1.2), flat grain x0.73 -> x1.00, mean +2.6.
    - Why `deblockJpeg` darkens the shadows (`j17_pts.txt`): it doesn't change the scan's levels, but it smooths the darkest
      outliers (block edges, grain), so the f's 0.3 % point, which the colour stage stretches to 16, sits 2 levels higher
      (27.8 against 25.8 without it, 2025 25.6) while its 10 % point is unchanged (29.1 / 29.3). v275's darks crowd right
      above that point, so the stretch and the shadow lift make the 2 levels ~8 at the 10 % point. The same on v372,
      weaker (10 % point +3); any clip with large flat darks should be affected. Test of the low point (smaller
      `ignore_low`, the point from the non-deblocked f as reference) asked of seiki15: `tests\2026-12-27-stretch-low`.
    - **Low-point test** (NOTES.md there; the repo colour scripts on the current f, only the stretch's low point changed;
      S0 = the working rc exactly). rc 10 % point minus 2025's, S0 (0.003, now) / S1 (`ignore_low = 0.001`) / S2 (0.0005)
      / S3 (low point of the non-deblocked f):
      v275 -8.4 / -6.8 / -6.3 / -0.1; v372 -4.0 / -3.0 / -1.8 / -0.6; v34 -2.4 / -0.4 / -0.1; v51 -5.7 / -3.9 / -2.9;
      v52 -2.7 / -1.1 / -0.6; v55 -5.8 / -3.7 / -2.1; v58 -1.3 / +0.1 / +0.3; v33 -0.1 / 0.0 / +0.1; v1 -0.6 / +1.2 / +1.8;
      v31 -1.8 / -0.8 / +0.5; v72 -1.6 / -1.0 / -0.7; v263 -0.5 / +0.8 / +1.2; v391 -0.3 / +1.8 / +2.9. Means move
      <= +0.9 (S1) / +1.5 (S2), the 90 % point doesn't move, no variant adds flat patches; the share at black comes back
      near 2025 with S1 (v34 2025 1.68 %, S0 1.97, S1 0.17; v275 0.00 / 1.14 / 0.21). A fixed offset (low point - 1) fits
      no clip set (the offset is 0-3 per frame; grey blacks).
      - The low point is all of `deblockJpeg`'s shadow effect (S3 brings v275 / v372 back to 2025).
      - A smaller `ignore_low` recovers part of it: S1 is the safe compromise (check set -3.9..+1.8 of 2025, S0
        -5.8..-0.1); S2 is better for the dark clips but lifts v1 / v263 / v391 1.2-2.9 above 2025. v275 (darks crowded
        above the point, no dark tail even at 0.05 %) gains little.
      - Full fix (untested): the stretch statistics from a non-deblocked luma (a second part 1 / 2, or statistics stored
        at part 1) while the picture keeps the deblock. Otherwise per clip: no `deblockJpeg` (v275 V3).
      - v261 with S1 (user's example; `stretch-low\v261\`, `compare.avs` = 2025 / current / S1 r, `v261_strip.png`,
        `v261_darks.png` = frame 2's darkest window 1:1 and (y - 16) x 3): r mean / 10 % / 90 % | share <= 17: 2025 146.7 /
        40.5 / 211.7 | 0.75 %; current -1.0 / -1.3 / -0.3 | 1.29 %; S1 -0.6 / -0.2 / -0.2 | 0.68 %. Per frame S1 raises
        the 10 % point by 0..+3 (most on frame 2, the end of the Bck range). Only the deepest blacks change (the coat a
        few levels lighter, the fur's mid-darks stay); at half size the three look the same.
      - User 2026-12-27: decisions after the full visual compare (several clips have custom settings). The user's
        observation: in most colour clips the black level is not shifted after the deblock. Not measured. Possible reasons:
        the colour stage's levels average the points over +-9 frames, and GamMac sets each RGB channel's black first
        (`lo_th = 0.004`); colour darks may have a real dark tail that anchors the point, rather than v275's flat darks
        crowded above it; the colour curves are less steep near black.
      - **Scan of all B&W clips with S1** (seiki15, JOB 28 C, 2026-12-29; test only, nothing applied;
        `tests\2026-12-28-stretch-low-scan`: NOTES.md, `c_table.txt` / `.tsv` = per clip 2025 / current / S1 r: 10 % point,
        share <= 17, mean, P; `c_sum.txt`; `compare.avs` = all 72 clips, 9903 frames, ~4 GB at open, and
        `compare_NNN-MMM.avs` per bundle, 0.2-1.6 GB: 2025 r (601 shown as 709) / current r / S1 r interleaved per frame,
        whole clips, label and frame number top left, 54 fps). The 72 clips whose r 10 % point or share at black was >= 3
        off 2025 (v275 / v372 excluded): colour and sharp of the repo scripts with `ignore_low = 0.001` in the per-frame
        `s8_autoLevelsF(filterRadius = 0)` line, everything else unchanged (`vNNN_s1_rc` / `vNNN_s1_r.mp4`; v105 / v107
        against their `full_nodb` batch render; v107-v109 keep their second call with `ignore_low = 0`). 144 renders, all
        frame counts match.
        - 10 % point, S1 minus current: median +1.6 levels (0 .. +14.8); it closes a median 30 % of the gap to 2025
          (quartiles 19 / 42 %). Mean: median +0.6. Share <= 17: median 0.68 % -> 0.35 %. P unchanged except v352 7.2 ->
          8.0 %.
        - Above 2025 with S1 (bright clips whose low end moves a lot): v411 mean 120.3 (2025 116.5, current 107.4), v297
          139.0 (129.3 / 124.2), v107 64.9 (61.1 / 60.1).
        - No effect (within 1 level): v97 v352 v266 v276 v269 v22 v112 v131 v81 v316 v340 v315 v371 v91 v346 v375 v259.
          Among them the dark clips with the highest 2025 P (v276, v340, v266, v269, v352, v315): their darks are most
          likely flat after `deblockJpeg`, so the 0.1 % and 0.3 % points are almost the same. S1 recovers only about a
          third of the 2025 black level; the rest needs the full fix above (statistics from the non-deblocked luma) or
          `full_nodb` per clip.
        - The 2025 r of v55 has frame 19 twice (the old `deFlickOverlappedInc` bug, 28 frames against 27); the compare
          files drop its position 20 so the columns stay aligned.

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
