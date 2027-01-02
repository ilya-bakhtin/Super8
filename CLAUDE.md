# Super8 restoration — AviSynth pipeline

Restoration of family Super8 film scans. Everything is hand-written AviSynth+ (`.avs`) plus Windows
`.bat` files; there is no build system. Each film directory is self-contained.

Two generations of workflow exist:
- **Current** (described below; has `s8_functions.avs`): `1977-1979/`, `1981-1982-Kemerovo/`,
  `1983/Moskva-Tallinn/`, `1983/Petrohrad-Kemerovo/`, `1987/`, `1989/`. Works from 2K scans.
- **Older** (`1979-Leto`, `1980-Leto`, `1981-1982`, `1981-Leto`, `1982-1983`, `1982-skola*`, `1983-1984`,
  `1983/Niznij-Lyskovo-Barmino`): built on 720p/1080p transfers; per-source-file
  `<transfer>.mov.avs` scripts, batch folders with `vNNN.avs/.vdscript/.log` at the top level and
  `pass2/`, `pass3/` stage folders (`pass3/repl*.ps1` = bulk path rewrite of the scripts).
  Treat these as finished/archival unless asked.

## Layout of a film directory

```
<film>/
  common.avs              global source_dir / destination_dir / dst_dir (NAS working folder)
  s8_functions.avs        shared function library (Filter, AdjustColor, adjustSize, adjustBorders, deScratchBlock, …)
  deflick_overlapped.avs  tiled local deflicker + Fwd/Bck/Inc propagation wrappers
  spots.avs               (1977-1979 only) dust / scratch removal used by deshake pass 2
  prepare_avs.exe         per-clip script generator (see below)
  mask*.png               optional scratch masks for deScratchMask*
  NNN-MMM/                one batch of ≤32 clips (001-032, 033-064, …)
    <film>.avs            batch master script (cut list, crops, deflicker, frame patches, colour blocks)
    entries.txt           clip names of the batch (v1, v2, … or v385 …)
    render_one_clip.bat   render all stages for one clip:  render_one_clip.bat 396
    delogo/               (some films only) pre-deshake cleanup: inpaint fixed corner defect, rotate, deScratch
    deshake/  color/  sharp/   one folder per stage, each with render.bat + render-step.bat
  combined/<film>.avs     final assembly of all clips + frame-rate conversion
  combined/render-step*.bat
```

The shared scripts (`s8_functions.avs`, `deflick_overlapped.avs`, `common.avs`, `prepare_avs.exe`) are
**copied per film and may have diverged** — edit the copy in the film you are working on.

## Data flow and file naming

Every stage is a separate render: an `.avs` is piped by ffmpeg (yuv4mpegpipe) into x265 `--crf 12
--preset slow --tune grain` (1977-1979 001-032: lossless 4:4:4 in deshake, colour and sharp; see 1977-1979 below),
muxed by MP4Box into an mp4 on the NAS working folder (`dst_dir` from
`common.avs`, `\\seiki5\n\Media\video\Super8\wrk\<film>\`; the `.bat` files address it as a drive letter,
`n:\` for 1977-1979, `m:\` for older films). The next stage reads that mp4 with `LSMASHVideoSource`.
1977-1979 001-032 and `combined` (2026-12-19): one ffmpeg process opens the script, encodes with libx265 and writes the
mp4 itself (no `.h265`, no MP4Box, no temp dir; see Running).

```
sources (E:\media\video\Super8\Sources\<film>\*.mov)
  │  batch <film>.avs defines clip variables vNNN
  ├─ delogo/vNNN.avs     corner-defect inpaint (+ rotate / deScratch)    → vNNNm.mp4   (optional stage)
  ├─ deshake/ pass 1     VirtualDub /s vNNN.vdscript (Deshaker pass 1)   → deshake/vNNN.log
  │           pass 2     vNNN-1.avs: Deshaker pass 2 + SMDegrain         → vNNNf.mp4
  │                      1977-1979 001-032, two renders:
  │                      vNNN-1.avs: descratch + Deshaker pass 2         → vNNNd.mp4 (lossless)
  │                      vNNN-2.avs: spot removal + SMDegrain            → vNNNf.mp4 (12 bit)
  ├─ color/vNNNr.avs     levels / tone curve / colour, resize to 1080h  → vNNNrc.mp4
  ├─ sharp/vNNN.avs      SMDegrain + UnsharpMask + adjustBorders         → vNNNr.mp4
  └─ combined/<film>.avs all vNNNr.mp4, RIFE 18→60 fps, concatenated     → final mp4 (x265 crf 21, 60 fps)
```

Suffixes: `m` = delogo output, `d` = deshaked before spot removal (001-032), `f` = deshaked, `rc` = colour-corrected,
`r` = final per-clip.

## Stage details

- **Batch master `<film>.avs`** — loads the scan(s), forces 18 fps, holds the scene-cut frame list
  (comments with running clip counts and `skip` ranges). Per clip: `vNNN = full.trim(a,b)`, per-clip
  crop (offsets follow frame-gate drift; single misframed frames get their own crop), optional
  `extractY` (B&W films), deflicker on selected frame ranges, deScratch, frame patches from other
  transfers. `global src` (cropped/resized reference) is used by `adjustBorders` for the common width.
  Every stage script `import`s this file, so it must parse, and a clip's block must be **uncommented**
  for the delogo/deshake stages to see `vNNN`. Working convention: all clip blocks are wrapped in
  `/* … */` except the one(s) being worked on; `#return vNNN.histogram…` lines are previews.
  The bottom `/* … */` section holds the colour-stage blocks (one per clip, ending in `#adjustframerate`).
  1977-1979 001-032 (all 32 blocks uncommented): each block is wrapped in `if (s8_want("vNNN")) { … }`
  (`s8_functions.avs`). A stage script sets `global s8_clip = "vNNN"` (deshake pass 1 and part 1) or `""`
  (sharp) before it imports the master, and only that block is built: the master loads in ~3 s, not
  ~2 min / ~5 GB. Without `s8_clip` no block is built (colour scripts: their `split-avs` output starts with
  the `import` and reads `vNNNf.mp4`), unless the master sets `global s8_preview = "vNNN"` (or `"all"`; a
  commented line sits below its imports) to preview with the master opened by itself. `s8_clip` wins over
  `s8_preview`. The two scan files at the top are `scan1` / `scan2` (were `v1` / `v2`), so a clip whose block
  is not built is undefined (error) instead of silently meaning a scan file.
- **delogo** — despite the name, not a logo: it removes a defect that sits at a fixed position in the
  frame, before stabilization starts moving it around. `PrepareMask` builds a mask from the **dark**
  pixels in the top-left `mask_w × mask_h` corner (in 1983 footage this is a dark notch hanging off the
  frame line, most likely a camera-gate defect); 1987/1989 use a fixed rounded-rectangle mask
  (`prepare_solid_mask`). The masked area is filled with `ExInpaint` and then covered by a heavily
  blurred copy through a soft mask. 1987/1989 variants also straighten tilted frames (`rotate` +
  `fill_wedges`, when `vNNN_angle` is defined), and 1989 applies fixed levels and `deScratch` here.
- **deshake** — `vNNN.avs` returns the clip as RGB32 for VirtualDub pass 1 (writes `vNNN.log`:
  per-frame dx, dy, rotation, zoom). `vNNN-1.avs` loads `Deshaker_64.vdf` via `LoadVirtualdubPlugin`
  (MT_SERIALIZED), appends 30 padding frames and trims 30 at the start to compensate Deshaker's 30-frame
  look-ahead, then runs `Filter(...)` (SMDegrain, tr=3). Deshaker config strings are inline (`19|1|…`
  pass 1, `19|2|…` pass 2). 1977-1979 001-032 so far: pass 2 also removes dust and scratches (see 1977-1979
  below), so it reads the clip's pass-1 log twice (Deshaker and `deScratchFilm`). It is split in two:
  `vNNN-1.avs` (descratch → `Prefetch(6)` → Deshaker → `vNNNd.mp4`; `render-1.bat` → `render-step.bat`) and
  `vNNN-2.avs` (reads `vNNNd.mp4`, no master import: `spotRemoveMC` + `Filter` → `vNNNf.mp4`; `render-2.bat` →
  `render-step-2.bat`). Reason: Deshaker is MT_SERIALIZED and pre-rolls 30 frames. Temporal filters after it
  request frames out of order, and each request makes it re-run the pre-roll (the one-script version gave
  no v32 frame in 100 min). Without a `Prefetch` before it, its upstream filters also run inside its lock.
- **color** — `vNNNr.avs` = `import` of the batch script + that clip's colour block. Colour films use
  `AdjustColor` (ColorYUV offsets → GamMac auto white balance → optional R/B gradation curves / Expr →
  saturation). B&W films use a 3-segment luma tone curve in `Expr` (see 1977-1979 below). Then
  `autolevels`, `adjustSize` (gaussResize to 1080 high), `assumeFPS(18)`, blank audio (001-032: none, see Silent
  audio under Gotchas).
- **sharp** — `Filter` (SMDegrain again), YV12, `UnsharpMask(strength=500, radius=5, threshold=1)`
  (large-radius local contrast), `adjustBorders` (1080 high, right-padded to the common mod-16 width so
  all clips can be concatenated). `UnsharpMask` is warpsharp.dll (2011 x64 build of the WarpSharp package): it
  takes only YV12 / YUY2 (YV24 crashes the process without an error message) and sharpens only the luma.
  1977-1979 001-032 so far: stays YV24 and uses `UnsharpMaskExpr` (s8_functions), an exact Expr replica of the
  plugin (blur = (2r+1)² box mean truncated, edges repeated; where |x − blur| > threshold: x + floor((x − blur) ·
  strength / 128)): same luma as before, chroma at full size; props BT.709 tv; `sharp\render-step.bat` x265
  `--lossless --bframes 0 --keyint 1` + the colour stage's tags, so `vNNNr.mp4` is lossless 4:4:4 (most likely
  too much for the TV; the final film stays 4:2:0). From 2026-12-21 the sharp stage uses `UnsharpMaskPre(strength=500,
  radius=5, threshold=1)` ("pre500", user's choice after `tests\2026-12-19-usm`, which compared plain USM 500 / 400 / 300
  and pre500 on v32, v9, v1 and v13). It is `UnsharpMaskExpr` applied to a `RemoveGrain(12)` copy; the luma becomes
  x + (USM(pre) − pre), the chroma is unchanged. It amplifies the grain less. Since 2026-12-23 the sharp stage uses
  `UnsharpMaskPreF(strength=500, radius=5)` instead: the same in float, without threshold or truncation (user's choice
  after `tests\2026-12-22-shadows-usm`). With threshold 1, the integer steps (0 for a difference of 1, +7 for 2) switched
  on and off from pixel to pixel on smooth areas: light worm-like specks on snow and dark cloth in the 033-064 render.
  In 001-032, `sharp\v9.avs` keeps its hand-set plain USM 300 (`UnsharpMaskExpr`, threshold 1).
- **combined** — loads every `vNNNr.mp4`, `FR()` = `FR_RIFE` (RIFE model 69, 18→60 fps, pads the tail
  so the 10/3 ratio divides cleanly); `FR_MVT` (FrameRateConverter) is the fallback for clips RIFE
  handles badly. Both end in YV12 (`FR_MVT` got a `ConvertToYV12()` for the YV24 sharp output: spliced clips
  must share a format). `FR_RIFE`'s `ConvertToPlanarRGB()` reads `_Matrix` from the clip (tagged 709 from
  001-032 on). Since 2026-12-21 it goes back with `matrix = "Rec709"`. The default (601) did not change B&W, but it would
  have shifted colours by up to 19 levels in Y and 9 in U, on a synthetic colour clip.
  Clips are concatenated in batch groups (`v001_032 + …`). The script is often left in a
  comparison state (`interleave` with an older transfer) — check the final `return`/`last` before
  rendering.
  1977-1979 since 2027-01-02 (user's choice of layout), four parts:
  - `combined/clips.avs`: the clip lines of the film with their cuts, one `if (c8_want("NNN-MMM"))` block per section,
    loads with `threads = 1` (~20 MB per clip instead of ~95). The importer sets `global c8_section` (`"all"` = every
    section).
  - `combined/1977-1979.avs`: only the A/B comparison with the 2019 720p render. `global c8_section` at the top selects
    the 720p block (`if (c8_inA)` .. `c8_inE`; 225-256 joins B and C), the section's list of 720p frames, its clips
    (`Import` of clips.avs) and its `v1` line: switching the compared section = changing that one line. The clips the
    2019 render left out (v59, v117, v316, v325) are loaded but not in the `v1` lines.
  - `combined/final.avs`: the film. Every clip through `FR` at its 2019 rate (user 2027-01-02): `vNNN.FR(r)`, `FR` =
    18; `FR_RIFE` / `FR_MVT` take `fps_in` (factor 60 / r, e.g. 15/4 for 16). The rates are the 2019 part scripts'
    `assumefps` (seiki15 JOB 35 rebuilt the 2019 render from them, `tests\2027-01-02-rates`; the 720p blocks have the
    same rates, except v239 = 16): 278 clips at 18, 68 at 16, 58 at 12, v293 v310 at 14, v337 at 8, v132 at 24 (no
    conversion in 2019). No 2019 rate (left out of the 2019 render): v59, v117, v214-v225, v316 = 18 (user), v325 = 12
    (both neighbours). v153-v155 are left out, v006 keeps `FR_MVT`. 87,477 frames at 60 fps (24.3 min).
  - `combined/final/1977-1979-NNN-MMM.avs` (13 sections: set `c8_section`, import final.avs) and
    `combined/render-final.bat <NAS dir> [section ...]`: renders the sections through `render-step.bat` and joins them
    with ffmpeg's concat demuxer (stream copy) into `<NAS dir>\1977-1979.mp4`; with sections named, only those (no
    join). One section = 32 clips in RAM, and a failed render costs one section. All sections on one machine (RIFE).
    Checked with blank clips (2027-01-02): all 13 comparison sections give the same v0 / v1 lengths as before, all 13
    final sections the expected frame counts; the batch flow with stub render-steps.

## Deflicker (`deflick_overlapped.avs`)

- `deFlickOverlapped(step=200, …)` cuts the frame into overlapping 2·step tiles, runs `deFlicker`
  (lag/radius 1) on each tile and cross-fades the overlaps with linear ramps (`mergeDiv2`, `mergeDiv2H`)
  → spatially local flicker correction. `toward_darkest`, `right2left`, `noise_u/v` are parameters of a
  **modified Deflicker.dll**, not stock Deflicker 0.4. `toward_darkest` requires YV24.
- Propagation wrappers, applied to short `trim` ranges inside a clip:
  - `deFlickOverlappedBck` — anchored on the last frame, works backwards (used at the start of a shot:
    camera start-up exposure). Only with `toward_darkest = true` (as in all 159 calls in the 1977-1979 masters,
    2026-12-27): with `false` the plugin is causal (lag = previous frames) and the call changes nothing. A backward pass
    with `false`: `Reverse().deFlickOverlappedFwd(...).Reverse()` (seiki15, `tests\2026-12-27-v72-f5-7`).
  - `deFlickOverlappedFwd` — anchored on the first frame, works forwards (shot tails).
  - `deFlickOverlappedInc` — from both ends towards the middle (bursts inside a shot).
- **`deFlickOverlappedInc` bug with 1–3 frames** (found 2026-12-21). The function deflickers the first frames into `rl`
  (frames 0–1 and onwards) and the last frames into `rr` (frames n−2, n−1 and backwards), then returns `rl + rr`. With
  fewer than 4 frames the two parts overlap, so the shared frames come out twice: 1 frame gives 2, 2 give 4 (0, 1, 0, 1),
  3 give 4 (0, 1, 1, 2, the middle frame twice). From 4 frames on the output is correct. A clip with such a call has a
  doubled frame: a visible hold, one frame longer than its cut range. Its Deshaker pass-1 log is made from that output,
  so it shows the duplicate as a zero-motion line (match 100.00).
  - Fixed only in the 1977-1979 copy:
    `return c.frameCount <= 2 ? rl : c.frameCount == 3 ? rl + rr.trim(1, 0) : rl + rr`. The output for 4+ frames is
    bit-identical to before. The only affected clip was 033-064 v55; its log was shortened (see 1977-1979).
  - Still unfixed: the copies in 1981-1982-Kemerovo, 1983/Moskva-Tallinn, 1983/Petrohrad-Kemerovo, 1987 and 1989, and
    `deFlickOverlappedIncMC` in 1977-1979's experimental `DeflickIncrementalInc.avs`. The older-generation films don't
    have the function.
  - Scan of all scripts on 2026-12-21, commented-out blocks included: 1977-1979 has 88 calls, the other films 57
    (Kemerovo 13, 1983 34, 1989 9, 1987 none). Apart from v55, every call gets 4+ frames, or 3 frames followed by
    `.trim(1, -1)`, as in 353-384. That pattern keeps only the middle frame, so it is safe with either version. Only the
    current scripts were scanned: renders made from earlier versions of the scripts may differ.
  - When revisiting another film, or adding a call on 3 frames or fewer: port the fix to that film's copy first. If the
    fix shortens a clip that already has a pass-1 log, remove the duplicate's zero-motion line from the log and renumber
    the following lines (what a new pass 1 would give, as done for v55), or re-run pass 1. Look for doubled frames in
    that film's existing renders too.
- `correct_left_side` — repeated `right2left` deflicker passes over progressively narrower left-edge
  strips (800 → 60 px).

## prepare_avs.exe

The user's own generator; source on the build VM share `Z:\video_utilities\prepare_avs`
(`s8-avs-creator.cpp`, `split_avs.cpp`); the `*.exe` (film root) is git-ignored. The copies in the film
folders are the Jan-2023 build, except `1977-1979\prepare_avs.exe` (old one kept as `prepare_avs.exe#`):
the fixed build (2026-12-14, `build.bat` → `Release\prepare_avs.exe`, md5 1221b1d3…) adds `-o`/`-e` and
the fixes below. It produces byte-identical files otherwise.
- `prepare_avs -s8-avs [-o <out dir>] [-e <entries>] [template]` (run inside a stage folder): for each set
  `template[-N].avs` / `.vdscript` / `.render` writes `vNNN[-N].avs`, `vNNN[-N].vdscript` and
  `render[-N].bat` (one block of `template[-N].render` per clip, or `call render-step.bat %1 vNNN`
  without a `.render`). Placeholders: `$$$clip$$$`, `$$$dir$$$` (`\\` in `.vdscript`), `$$$dir_ds$$$`,
  `$$$sad$$$`, `$$$sadc$$$`. In a `.render`, `$$$clip$$$` / `$$$clip_c$$$` are the generated script's full
  path without extension and `$$$clip_name$$$` its file name (`vNNN-2.avs`); there is no bare clip name. Entries come from `-e`, else redirected stdin (`< ..\entries.txt`); the
  fixed build falls back to `..\entries.txt` when stdin is a console (the old one waits for input).
  An entry line is `vNNN [sad [sadc]]`; a missing sad is `1100`. Old build: a lone sad value is dropped
  (→ 1100) and double spaces give an empty value; fixed build: any whitespace, sadc defaults to sad.
  An explicit `template-1.avs` writes `vNNN-1.avs` in the fixed build, `vNNN.avs` (!) in the old one.
  `$$$dir$$$` is the current folder as the shell spells it (`c:\` vs `C:\` shows up as a diff).
- `prepare_avs -split-avs [-o <out dir>] <master.avs>` (inside `color/`): between two `#******` lines, the
  first `#<n>` comment is the first clip number; each blank-line-separated block whose last line contains
  `adjustframerate` or `assumefps(24)` becomes `v<n>r.avs` = `import("<master>")` + the block. The old
  build numbers blocks by position (a block without the marker shifts all later clips) and drops a final
  block not followed by an empty line; the fixed build takes `n` from the block's `vNNN = …` line, warns on
  mismatches, treats whitespace-only lines as blank and writes the final block.
- Use `-o` to regenerate into a scratch folder and diff before overwriting: regeneration replaces all
  per-clip files and `render*.bat` (hand `rem`s, hand tuning).
- The 1977-1979 templates hard-code thSAD (900; 400 in 001-032 with spot removal), while the generated
  `vNNN-1.avs` (001-032: `vNNN-2.avs`) / `sharp\vNNN.avs` were hand-tuned (e.g. v9 = 300, plus USM 300 in
  `sharp\v9.avs`), so re-generating overwrites the tuning unless the templates use `$$$sad$$$` and
  `entries.txt` carries the values.

## Running

- Pass 1 for a batch: `deshake\render.bat` (VirtualDub null pass per clip).
- One clip through all later stages: `render_one_clip.bat <N>` from the batch folder (lines are
  `rem`-ed in and out depending on which stages need re-rendering). 1977-1979 has it from 129-160 on.
- One stage for the whole batch: `<stage>\render.bat <NAS dir>` (calls `render-step.bat` per clip).
  Deshake pass 2: `deshake\render-1.bat <NAS dir>`; in 1977-1979 001-032 followed by `deshake\render-2.bat <NAS dir>`.
- Final: `combined\render-step.bat <NAS dir> <film>`. 1977-1979: `combined\render-final.bat <NAS dir> [section ...]`
  (`combined\render-step.bat` with `1977-1979` would render the A/B comparison).
- Toolchain: AviSynth+ (64-bit) with LSMASHSource, MVTools2/SMDegrain (+ DePan, DePanEstimate), fft3dfilter,
  masktools2, RgTools, DeScratch, GamMac, ExInpaint, FrameRateConverter, RIFE; VirtualDub2 + Deshaker 3.1;
  `C:\Users\ilx\wrk\ffmpeg\ffmpeg.exe`, `C:\Users\ilx\wrk\x265\x265.exe`, `C:\Program Files\GPAC\mp4box.exe`.
  These are Windows-only; nothing here can be rendered from a POSIX shell, but scripts can be read and
  edited anywhere.
- Two render machines: this laptop and seiki15 (repo at `D:\Users\ilx\wrk\video\Super8`, tools under `D:\`; git is
  `D:\Program Files\Git\cmd\git.exe`, not on PATH; no `C:\Users\ilx\wrk`). In the desktop session on seiki15, no drive
  letters are mapped: `\\seiki5\n` is connected by UNC, so pass the UNC path to `render*.bat`
  (`\\seiki5\n\Media\video\Super8\wrk\1977-1979`). seiki15's ffmpeg has libx265 4.3+45 (the laptop's 4.3+2).
  1977-1979 001-032 and `combined` run on both (2026-12-19):
  - the render-steps need only ffmpeg (gyan.dev build: AviSynth input, libx265, aac). `1977-1979\tools.bat`
    sets `FFMPEG`: the laptop path, else seiki15's `D:\Program Files\ffmpeg\bin\ffmpeg.exe`. Each render-step
    calls it via `%~dp0`;
  - the Deshaker vdf (`deshake\template-1.avs`) and `RIFE.dll` (`combined`) are taken from `C:\Program Files…`
    if `Exist()`, else from `D:\Program Files…`;
  - the deshake part 1 scripts set `source_dir = ScriptDir()` (their own folder, which holds the pass-1 logs)
    instead of the `$$$dir_ds$$$` path prepare_avs writes in. `ScriptDir()` is absolute, ends with `\`, and
    returns the main script's folder again after an `Import`.
  - Pass 1 (`deshake\render.bat`, `vNNN.vdscript`) is still tied to the machine prepare_avs ran on: absolute
    paths, `C:\Program Files\VirtualDub`. seiki15 has VirtualDub 1.9.11 in `D:\Program Files\VirtualDub`.
  - `combined\render-step-264.bat` (x264, `m:`) is a stale alternative.
  - RIFE: until 2026-12-19 seiki15 had RIFE 1.2 (= the laptop's `plugins64\rife.1.2`), models 0-55, so `model = 69`
    failed there. Since 2026-12-19 seiki15's `plugins64\rife` is the laptop's (1.5 GB, models 0-73; all 191 files
    md5-identical, `model=69` with `gpu_thread=1` runs on the UHD 630). The old one is `rife.1.2` there too.
    GPUs: laptop AMD Radeon (5650U), 2 compute queues; seiki15 only Intel UHD 630, 1 queue (Vulkan lists it twice,
    devices 0 and 1). `gpu_thread = 2` fails there ("must be between 1 and 1"). So `FR_RIFE` uses
    `gpu_thread = 1`: on the laptop, 1 and 2 give the same frames at the same speed (0.45-0.53 s per output frame at
    1520x1080). RIFE is deterministic per GPU, but AMD and Intel will hardly give identical frames: render all of
    combined on one machine. Keep `model` as an index: `model_path=` gave different frames on every run (2026-12-19).
  - The other bundles still have the laptop paths.

## Gotchas

- All drive letters except `c:` are NAS shares (`e:` `f:` `m:` = `\\seiki15`, `n:` = `\\seiki5`).
  `render-step.bat` derives the MP4Box temp dir by replacing the output drive letter with `e:\` and
  `video\` with `video\tmp\`. Some copies replace `m:\` while 1977-1979 passes `n:\`, so the
  replacement does nothing and the temp dir stays on `n:` (works either way). 1977-1979 001-032 and `combined`
  have no MP4Box and no temp dir; the output folder may be `n:\…` or `\\seiki5\n\…`.
- Silent audio track: the stage mp4s carry a silent audio track because the user's TV shows an annoying banner
  whenever it opens a video-only mp4. Older copies: the scripts add blank audio (`BlankClip` + `audioDub`, or
  `add_blank_audio` in the colour blocks) and `render-step.bat` gets it with a second ffmpeg pass that opens the
  script again. 1977-1979 001-032: the scripts have no audio. The render-step's ffmpeg takes a second input,
  `-f lavfi -i anullsrc=r=48000:cl=stereo`, encodes it to AAC, and `-shortest` cuts it at the end of the video
  (101 frames: video 5.6111 s, audio 5.6107 s). Until 2026-12-19 the render-step counted the frames of the `.h265`
  with ffprobe and used `-t <ms>ms` instead. `vNNNd.mp4` has the track too. The older copies write AC3
  (`-acodec ac3`, `.ac3`); it must be AAC (`.m4a`, user's rule). The combined script still adds its own blank audio
  (end of `combined/1977-1979.avs`). `combined\render-step.bat` now takes video and audio from one open of the
  script (`-map 0:v -map 0:a`).
- Because every stage imports the batch master, an uncommented clip block with heavy deflicker chains is
  re-built each time a color/sharp script loads (slow open, same output; 001-032 with all 32 blocks:
  ~2 min and ~5 GB per load, avoided by the `s8_want` guard, see Batch master).
- Git Bash `sed -i` reads CRLF files in text mode: a `\r` in the pattern never matches and the file is
  written back with LF. Edit CRLF scripts with Python (`newline=''`) or re-add the CRs afterwards. `grep`
  is no CR detector either (`grep -c $'\r$'` gives wrong counts): count `\r\n` with Python. Git stores LF
  (`core.autocrlf=true`, `git ls-files --eol`: `i/lf w/crlf`).
- AviSynth+ `ConvertBits(8, dither = 0 or 1)` ignores `fulls` / `fulld` and divides by 256 (a 16-bit full-scale value
  v * 257 comes out + 0.4 % too bright; tested 2026-12-23). Keep 16-bit data that will be dithered in the x 256 convention.
- `ScriptClip` scripts share one variable space, and a ScriptClip whose input comes from another ScriptClip evaluates that one
  nested inside its own script: the inner one resets `current_frame`, `last` and its own variables. Read frames with
  `clip.Trim(k, -1)` rather than a runtime function's offset, keep `last` in a variable first, and give each instance its own
  variable names (`s8_autoLevelsF`, 2026-12-23: the chained second instance read wrong frames and stretched the wrong clip).
- Keyframes in the lossless intermediates: x265's default keyint is 250, so a clip (`--bframes 0`) has one
  keyframe per 250 frames, and LSMASH decodes again from the last keyframe on every backward request. The
  colour chain (`autolevels(filterRadius=9)` + `Prefetch`) makes many: in the 001-032 bundle run the colour
  stage averaged 2.9 s/frame and v15 slowed from 2.6 to 7.7 s/frame towards frame 200. `--keyint 1`
  (all-intra) costs +1.5 % size, encodes faster and made the colour chain ~9× faster on v15
  (`tests\2026-12-17-keyint`). All four 001-032 render-steps (d, f, rc, r) use it (`keyint=1` in `-x265-params`);
  the other bundles do not.
- libx265 in ffmpeg (laptop: x265 4.3+2) vs the old x265.exe (3.5+1), checked 2026-12-19 on 101 frames of v31 (scratch,
  not on the NAS):
  - lossless output decodes to the same frames;
  - size +0.006 %, same speed;
  - same tags (hvc1, pc/tv, bt709, SAR 1:1);
  - LSMASH reads 18/1 fps, the frame count and the props the same. ffmpeg's mp4 has an edit list, but without
    B-frames that does not trigger the 25 fps fallback.

  `-x265-params` override the colour tags that ffmpeg reads from the script's frame props. Without them,
  frame 0's props end up in the file. ffmpeg's mp4 has no `colr` box (MP4Box copied the VUI tags into one): the tags
  are in the HEVC VUI only. Besides that it writes `pasp 1:1`. `combined\render-step.bat` therefore pins
  `range=limited` + bt709; x265.exe had written no tags there. `-loglevel level+error -stats` shows only the progress
  line. Lossy encodes (combined crf 21) will differ a little from the old x265.exe.
- mvtools2 runs multithreaded inside (`mt=true` by default, through `avstp.dll`) and splits each frame into one strip per avstp
  thread; the vectors at the strip borders depend on the strip count. Without a fixed count the output depended on the machine's
  logical CPUs: laptop 12, seiki15 6. v32 then differed in every frame of d, f and rc; d only on the scratch repairs (checked
  2026-12-19, `tests\2026-12-19-s15-determinism` on the NAS).
  - 1977-1979 `common.avs`, imported by every stage that uses mvtools, sets
    `avstp_threads = BlankClip(length = 1).avstp_set_threads(6)`; `combined/1977-1979.avs` sets it too. It is an assignment, so an
    Import does not change `last`.
  - With it, everything except RIFE is byte-identical on both machines. A synthetic suite of 32 cases showed every other filter
    identical on AMD and Intel: float Expr, masktools, RgTools, DePan(Estimate), DeScratch, Deflicker, SmoothD2, Deshaker, the
    colour chain. So were v32 parts 1 and 2 with a fixed count.
  - Former exception, fixed 2027-01-01 (e1a7b123; found 2026-12-30/31, `tests\2026-12-30-v107-d-repro`, NOTES.md and
    `depan\` there): `deScratchBlock(..., ratio = N)` (s8_functions) gave a different result in every process. With `ratio`
    != 1 the mask was made from the block downscaled by N, but `mt_merge` used it on the block resized back, so outside the
    mask's top-left 1/N corner it read past the mask frame (garbage). The mask is all zero, so the intended result is the
    descratched block everywhere; the fix scales the mask back with the block (`PointResize`). The block stays at 1/N
    resolution, as in every render before. Only 097-128 v107 and v109 call it with `ratio` (3, twice each), and no other
    film's copy has the function. Their d (and so f, rc, r) were random samples inside the block (seiki15: 19-21 % of the
    block's pixels, up to 36 levels; laptop synthetic: 4 runs, 4 results). The block also feeds `deScratchFilm`'s line
    pattern, so the weave estimate and repairs elsewhere in the clip shifted slightly too. Both clips were re-rendered with
    the fix (JOB 32, ENHANCEMENTS.md). DePanEstimate itself is deterministic (seiki15 and laptop, 6 and 24 processes, same
    DLLs); a first reading on 2026-12-30 had blamed it.
  - 12 made seiki15's part 2 65 % slower; 1 (= `mt=false`) slows SMDegrain. Laptop renders made before this (12 strips) cannot be
    reproduced bit-exactly any more. The other films' `common.avs` copies don't have the line.
- Media (`*.mov`, `*.mp4`, `*.avi`, `*.lwi`, `*.tiff`), `*.exe` and `*.bak` are git-ignored. Tracked:
  `.avs`, `.bat`, generated `.vdscript`/`.render`, Deshaker `.log` files, `entries.txt`, mask `.png`.
  Commits are named after film/batch, e.g. `1977-1979/353-384`.

## 1977-1979 specifics

- Scans are MJPEG 2048×1536, `yuvj444p` (full range, BT.601), 18 fps. Clips are cut from the uncropped
  `full` and processed at native resolution (~1888×1342); they are only resized to 1080 high
  (1520×1080) by `adjustSize` in the colour stage.
- B&W film. Sources: `1 cast…Res2K43…Speed18Fps.mov` + `2 cast….mov` (part 2 joined from frame 108),
  plus the older 720p scan (earlier scanner, different sensor) `11214 Bakhtin 02 S8.720p.mov` (`v0`)
  used as a donor for missing or damaged frames (e.g. v395, v398, v400) and as an A/B reference in
  `combined/`. Each scanner skipped frames in places (the 2K scan in v395, the 720p scan from
  v409's last 8 frames to about v410 frame 34).
  `cmp.avs` (film root) aligns the two scans frame by frame.
- Clips v1…v411 in batches `001-032` … `353-384`, `385-411` (last batch, renamed from `385-416`).
  No delogo stage.
- Possible enhancements and open items of the re-render (scratch removal on colour film, v13 false scratches, scratches in
  still shots, clip-specific fixes, things to judge on the TV): `1977-1979/ENHANCEMENTS.md`. Add new findings there.
- Re-render with the new pipeline, bundle by bundle. Wherever this file says "001-032" about it (deblockJpeg, `s8_want`,
  dust and scratch removal with pass 2 split in two, lossless keyint-1 intermediates, ffmpeg-only render-steps, colour 219
  and props, sharp 4:4:4 pre500), 033-064, 065-096 and 097-128 have the same too (prepared 2026-12-21, not rendered).
  The differences:
  - thSAD 400 everywhere, so no per-clip values. 033-064 v52 v55 v56 v57 v60 had 500 when the default was 900. 065-096
    v71 v74 v75 v76 v81 v90 v93 and 097-128 v97 v101 had 400, which is now the default (until then v71 v74 v93 had 900 in
    the sharp stage). Exception since 2026-12-24: 065-096 v75 has 300 in part 2 and sharp (user, after the ski-pole A/B
    `tests\2026-12-24-v75-poles\sad300`; the 400 render is kept in `sad400\` there);
  - 2025 look per clip (user 2026-12-28, after the full visual compare): 257-288 v275, 353-384 v372 and (2026-12-29)
    385-411 v411 are cut from
    `full_nodb` (the scan before `deblockJpeg`, set in the master header where a clip uses it), have no dust filter and
    thSAD 900 in part 2, and thSAD 900 + `UnsharpMaskExpr(500, 5, threshold 1)` in sharp. These "V3" renders reproduce the
    2025 r (`tests\2026-12-27-v275-old\variants`, `tests\2026-12-28-v372-v3`). `deblockJpeg` smooths the darkest outliers, so
    the per-frame stretch's low point rises and clips with flat darks crowded above it lose their shadows (ENHANCEMENTS.md);
  - `full_nodb` without the rest of V3 (2026-12-29, colour batch): 097-128 v104 v105, 193-224 v211 v213 (v107 and v190
    went back to `full` the same day: the user preferred the previous render).
    Their blocks stretch the levels in 8 bit (gamma 1.5-2.5, offsets, gains), which posterised the deblocked darks into
    black blotches with hard edges (`tests\2026-12-27-blotches`); from the scan before `deblockJpeg` they keep grain as in
    2025. Dust filter, thSAD and sharp stay as in the other clips;
  - picture kept from the dust / scratch filters per clip (2026-12-27 / 28, user): single frames from the d by `Trim` splices
    (129-160 v131 22, 257-288 v263 64, 289-320 v289 105 from `spotRemoveMC(wide = 48)`, 385-411 v404 46); rectangles by
    `spotKeepRect(c, src, f0, f1, x0, y0, x1, y1)` (`spots.avs`: `src` inside the rectangle on f0..f1, coordinates of the
    deshaked clip): 257-288 v280 (coat buttons), 097-128 v100 and 257-288 v274 (ski poles), 289-320 v289 frame 105 (two
    rectangles over the splice: arm and hand edges). v274's rectangles come from a
    second part 1 without the scratch filters, `deshake\v274n-1.avs` → `v274nd.mp4` (`render-step.bat <dir> v274n`; not in
    `render-1.bat`): render it before `v274-2.avs` whenever v274's part 1 is re-rendered. Bright-object guard
    (2026-12-28): `spotRemoveMC(bguard = 6, ...)` gives back a bright detection that has a similar blob within `bguard` px
    in the previous and next frame (flowers, buttons that move further than the compensation reaches); default 0 = off,
    bit-identical to before. Used ("gM") in 001-032 v1 and 161-192 v172 (`tests\2026-12-28-guard`);
  - none of these bundles has 720p donor frames;
  - pass 1 was not re-run; the 2025 logs match the clips (log lines = frames − 1), v55 after the fix below;
  - from 065-096 on, the master header has hair-removal functions: `deScratchMask` and `deScratchMask2` with the
    bundle's `maskN.png` (1–2 in 065-096, 1–6 in 097-128), and `solid_mask` + `ExInpaint` on the top strip. They are
    kept as they are (user 2026-12-21; the motion-compensated hair fill of `tests\2026-12-10-masks`, now in
    `wrk\1977-1979-0\tests\`, is postponed) and stay outside the `s8_want` guards;
  - 033-064 (2026-12-24, user): `deScratchHairBR(mask_file, x, y)` in the master header removes the same bottom-right gate
    hair from v57 frame 24 to v64 (065-096's `deScratchMask2` repair, window as parameters): v57 with its own `mask8.png`,
    v58–v64 with `mask2.png` shifted per clip. Masks in the film root and `033-064\` (`..\maskN.png`, as in 065-096).
    v57–v64 were re-rendered (`tests\2026-12-24-v57-hair`);
  - 033-064 (2026-12-25, user): `gatehair.avs` (film root, imported by the master header) removes the top-left gate hair
    in v33–v41. Each block ends with `vNN = vNN.gateHair(vNN.ExtractY().deHairGate(ScriptDir() + "deshake\vNN.log", 0, 0,
    960, 208, …))`: on the raw clip, luma only, so before `deScratchFilm` in part 1.
    - `deHairGate` fills the hair from scene-aligned neighbours (DePan with the pass-1 log), else spatially. v33 and v34
      detect it (v34 with a knot rectangle). v35–v41 use a mask of the V (`hairV_ext.png`; v37 the fixed `hairV.png`), moved
      per frame by `vNN_soff`. The film weaves in the scanner, so the hair moves in the raw frame (up to 36 px).
    - The offsets were measured on the raw clip with `tests\2026-12-24-v33-knot\track\match4.py`; remeasure after changing
      a block's crop. v41: frames 0–4 only (`last = 4`).
    - Paths are built from `ScriptDir()`, which is the master's folder while it is imported. `gateHair` adds a `Prefetch(6)`
      and raises `SetMemoryMax` to 10000: the scratch filters request the hair clip out of order (part 1 twice as fast).
    - The working folder has the test renders: the hair step was checked frame by frame against the integrated master. The
      previous files are in `tests\2026-12-24-v33-knot\prev\`. The pass-1 logs are the old ones (made with the hair);
  - some blocks lose the scan's frame props on frame 0 (see Deshake matrix) and end with
    `vNN = vNN.propCopy(full.trim(a, b))`:
    - 065-096: v66–v72 through the `ExInpaint` round trip; v75, v77–v79 through `colorYUV` on frame 0;
    - 097-128: v102–v104, v106, v110, v112–v114, v118–v120, v122, v123 through the round trip; v121 through `colorYUV`
      on frame 0. v107 (`autolevels` on frame 0) and v115 and v116 (`autolevels` over the whole clip) had no props at
      all, and part 1 would have stopped with an error.
    The `colorYUV` clips of 065-096 lie inside 16..235 (seiki15 measured the scan, 2026-12-21). Without the fix part 1
    would have stretched their contrast by 255/219 but clipped nothing visible;
  - 097-128 `deshake\` held 32 stray copies of the colour scripts (`split-avs` output of 2025-05-13), now deleted. In
    `color\`, `v116r.avs` still had X 1.9, while the master and the stray copy have 2.1. The regenerated script uses 2.1,
    while the old render most likely used 1.9.
  - 129-160 (prepared 2026-12-23, user: unattended, everything in order; parts 1-2 only so far): the first colour bundle
    (v132–v160 colour, v129–v131 B&W).
    - `template-1.avs` / `template-2.avs` pass `chroma = true` to `deScratchFilm`, `deScratchMC`, `spotRemoveMC`.
    - The master had a stray older draft of v161 (clip and colour block; 161-192 holds the current one), now removed, and
      so is `deshake\v161.log` (a copy of 161-192's).
    - `propCopy(full.trim(a, b))` on v130, v132 and v135 (`colorYUV` on frame 0) and on v134 and v139 (`autolevels` on the
      whole clip).
    - Some clips set their own speed (`assumeFPS(12 / 16 / 24)`), as in 2025.
    - `render_one_clip.bat` runs the new stages.
    - Its colour scripts use the float colour chain for colour film (see Colour stage below), regenerated 2026-12-23.
  - 161-192 (prepared 2026-12-23 like 129-160, colour scripts in float from the start): all 32 clips are colour.
    `propCopy(full.trim(a, b))` on v173, v174 and v186 (`autolevels` on the whole clip) and on v187 (`autolevels` /
    `colorYUV` on frame 0). The 2025 `render-184.bat` files (colour, sharp) are deleted.
  - 193-224 (prepared 2026-12-23 like 161-192): all 32 clips are colour. `propCopy(full.trim(a, b))` on v208 (`colorYUV`
    on frame 0) and on v209, v215, v216, v223, v224 (`autolevels` on the whole clip). v199 and v209 keep their hand-set
    thSAD 300 (part 2 and sharp), as v9 in 001-032. v209–v213 have a `b_expr` in `AdjustColor` and chroma curves in
    `ex_u` / `ex_v`.
  - 225-256 (prepared 2026-12-23 like 161-192): v225–v254 and v256 are colour, v255 is B&W. v255 (end) and v256 (start)
    take 720p donor frames from `v0`. `propCopy(full.trim(a, b))` on v237 (`autolevels` / `colorYUV` on frame 0), on
    v256 (donor frame 0), and on v225–v227, v229–v232, v239, v240, v247, v248, v250, v255 (`autolevels` on the whole
    clip). Hand-set thSAD 300 kept: v234 and v252 (part 2 and sharp), v253 (sharp only).
  - 257-288 (prepared 2026-12-23): v257 and v258 are the last colour clips, v259–v288 are B&W. B&W templates (as 097-128);
    `vNNN-1.avs` / `vNNN-2.avs` of v257 and v258 pass `chroma = true` by hand. The master had v288 outside the `/* */`
    and the v270 clip block twice (identical; one removed). `propCopy(full.trim(a, b))` on v283 (`colorYUV` on frame 0),
    v288 (`autolevels` / `colorYUV` on frame 0) and v257, v267, v268, v275, v284, v285 (`autolevels` on the whole clip).
    Hand-set thSAD 300 kept: v263, v265, v272, v288 (part 2 and sharp).
  - 289-320, 321-352, 353-384, 385-411 (prepared 2026-12-23, all B&W, templates as 097-128). In 2025 their templates had
    thSAD 900, and many clips were set to 300 by hand. Those keep 300 in part 2 and sharp (289-320: 17 clips, 321-352: 16,
    353-384: v357 v358 v379, 385-411: v385 v387 v389 v393 v394 v396 v404). 900 and 321-352 v339's 600 become 400.
    - Masters: clips being worked on sat outside the `/* */` (v320, v323, v351, v379, v396); now inside. 321-352 v342 had a
      preview `return v342.histogram…` without `#`, harmless inside the 2025 `/* */`; inside its `s8_want` block it ended
      the import before the block's `propCopy`. Now commented out (no other block has such a line).
    - 289-320 held old drafts of v321 / v322 (321-352 has the current ones) and an older `deshake\v321.log` (differs from
      321-352's), now removed.
    - 385-411's active `global filter16 = true` is commented out (`s8_functions.avs` sets it anyway).
    - `propCopy(full.trim(a, b))` where frame 0 loses the scan's props:
      - 289-320: v293–v295, v299, v302, v303, v313, v314 (`autolevels` / `colorYUV` on frame 0), v306 (720p donor
        frame 0), v317 (`autolevels` on the whole clip);
      - 321-352: v334 (donor frame 0), v342;
      - 353-384: v358;
      - 385-411: v398 (donor frame 0), v400 (all 7 frames are 720p donor frames).
    - 720p donor frames also in 289-320 v305 (end) and 385-411 v395 (every other frame from frame 9 on: the 2K scan
      skipped frames there).
  - Two pass-1 logs have appended partial re-runs after the full run: 257-288 v262 (frames 1–192, then 61–109 twice)
    and 289-320 v317. A frame listed twice takes its last entry, in Deshaker and in DePan (`deScratchFilm`; tested
    2026-12-23 on a synthetic log). So the log matches the clip (unique frames = frames − 1), although the line count
    doesn't.
  `deFlickOverlappedInc` bug (see Deflicker): 033-064 v55 `trim(18, 20)` had frame 19 twice (28 frames, in the old render
  as well). With the fixed function it has 27. Its pass-1 log lost line 20, the zero-motion step between the two copies,
  and lines 21–27 were renumbered 20–26: the log a new pass 1 would give.
  033-064 after seiki15's review of the master against the scans (2026-12-21, `tests\2026-12-21-033-064-review\NOTES.md`
  on the NAS; approved by the user, to be judged in the new render):
  - v48 ends at 3161 (3162 is a torn splice). The log lost its last line, and the combined v0 list skips v0o 3149;
  - v63 crop top / bot + 14: a frame line in the top rows;
  - v64 crop + 44 (was + 60) and `deScratchBlock(x = 1096)` (was 1080, the same scan position): a bright band at the
    right edge;
  - v60 / v61 stay as cut (frame 3852 between them is unused): the jump looks like a pan, but the user knows them as two
    camera runs a few seconds apart (2026-12-22).
- Colour stage = tone curve: per-frame `extractY.autoLevels(filterRadius=0)` stretches the 0.3 %/99.7 %
  points to 16..235, then `ex_pfx` sets P0=0.1, P1=0.9, G0=1/X, G1=Y; luma below P0 gets `V^G0`
  (shadow lift), above P1 `V^G1`, linear in between (normalised with 219 = 235−16; 001-256 still had 220,
  001-032 fixed), then `autolevels(filterRadius=9)`. X and Y (1.1–1.9) are the per-clip knobs. The second
  `autolevels` is a no-op after the per-frame one (the curve keeps 16 and 235); it only acts where the
  first is missing (the colour clips of 129-258) or has smaller `ignore_` values (097-128 v107–v110).
  Since 2026-12-29 (user, after `tests\2026-12-28-stretch-low-scan`) the B&W per-frame stretch has `ignore_low = 0.001`
  (0.1 % point; was 0.003): `deblockJpeg` smooths the darkest outliers, and with 0.003 the low point rose and the shadows
  lifted. Exceptions with 0.003: v297 (user: 0.001 overshoots 2025) and the V3 clips v275, v372, v411. The colour clips'
  `s8_autoLevelsCF` keep 0.003. Rendered with the full-range read below in JOB 31 (seiki15, 2026-12-30: rc and r of all
  clips; the previous files are in `wrk\1977-1979\prev-2026-12-29\`, details in ENHANCEMENTS.md).
  AutoLevels (0.12 Beta03, `plugins64`) is 8-bit only, ignores frame props and drops them from its output.
  - **In float since 2026-12-23** (001-128, user's choice after `tests\2026-12-23-shadows-16bit`, NOTES.md there). The 8-bit f
    had 1-level steps in its smooth darks (SMDegrain removes the grain that hid them). The per-frame stretch (×1.5–2) and the
    shadow lift (slope up to 9 at black) made them flat dark patches with hard edges (033-064 render, v51 v52 v55 v56 v58).
    A curve change can't fix that without darkening the shadows (seiki15's toe tests).
    - Part 2: `Filter(..., out16=true)` keeps SMDegrain's 16-bit result (`filter16`), and `template-2.avs` writes it with
      `ConvertBits(12, fulls = true, fulld = true)`: `vNNNf.mp4` is lossless 12-bit 4:4:4 (~2.3× the 8-bit size, same speed).
    - Colour blocks (s8_functions): `s8_lumaF` (luma as float, 8-bit units), `s8_levelsF` (the fixed `autolevels(...,
      autolevel = false)` of v111–v115, v125–v127), `s8_autoLevelsF` (the AutoLevels stretch: per frame the ignore points of
      the 8-bit rounding by `YPlaneMin` / `YPlaneMax`, averaged over ±filterRadius, no scene detection: a clip is one scene,
      user 2026-12-23), `s8_exprF(ex_y)` (the curve), `adjustSize` in float, `s8_toYV24` (ordered dither to 8 bit). rc stays
      8-bit; sharp and combined are unchanged.
    - The second `autolevels(filterRadius=9)` is left out where it was a no-op (124 blocks): in float the pixels just above the
      low point keep their fractions and the lift spreads them to ~16–24, so a second stretch would clip them again. v107–v110
      keep it with `ignore_low=0` (top end only).
    - Check: with `global s8_q8 = true` (round where the plugins rounded) and 8-bit input, all 128 new colour scripts give the
      old plugin chain's output within 1 (the 8-bit resize rounds differently; identical without `adjustSize`). v107–v110
      match it with the plugin's scene detection off (`sceneChgThresh=255`). On v52 the f was 12-bit: rc has the same mean,
      0.16 % at black instead of 0.57 %, and no patches.
    - Start-frame fix (2026-12-25, user; `tests\2026-12-25-adjust`, NOTES.md and `startfix\` there). A clip start levelled
      by the master's `deflickOverlappedBck` (or a plain `deflickOverlapped` on its first frames) matches its anchor in the
      tile means only: an overexposed first frame keeps compressed highlights, and the per-frame stretch took them back to
      full range (+13-25 levels in rc). `s8_autoLevelsF(..., head = k, tail = t)`: frames before k (after t) take the
      stretch points of frame k (t); default = unchanged. In 47 B&W clips (49 clip ends, chosen by `startfix\select.py`:
      still >= 4 off in r, >= 2 better in a simulation; list in ENHANCEMENTS.md), `head` = the Bck anchor or the frame after
      a plain deflicker range, `tail` = the Fwd anchor; set in the colour script and the master's colour block. Colour and
      sharp re-rendered; rc changes only before `head` / after `tail` (v109 also slightly on 2-10, its second stretch
      averages ±9). Colour film: `AdjustColorF(..., head, tail)` makes GamMac analyse frame `head` (`tail`) for the frames
      before (after) it, and `s8_autoLevelsCF` has the same parameters. In 47 colour clips since 2026-12-26 (v142, v143
      after the test in `tests\2026-12-25-adjust\gammac`; 45 more selected and rendered on seiki15, `gammac\all\`, NOTES.md
      there; list in ENHANCEMENTS.md): both calls get `head` / `tail`, except the scene-split blocks (v138, v153, v192),
      where only `AdjustColorF` does and a comment line says so. Six split blocks got worse with it and stay without
      (v160, v191, v234 in the test; v175, v232, v252 reverted after the render).
      `clamp = true` (both functions, 2026-12-27; default false = unchanged) also keeps the ±`filterRadius` averaging
      window inside `head` .. `tail`: without it the camera-start frames before `head` still enter the averages of the
      next ~9 frames (`tests\2026-12-27-colour-last-frames`). No effect with `filterRadius = 0`, i.e. on every B&W call.
      Synthetic check: default bit-identical to before; with `clamp` the frames `head` .. `tail` equal the function on the
      trimmed clip.
      Colour batch (2026-12-29, seiki15, `tests\2026-12-28-colour-batch`; list and numbers in ENHANCEMENTS.md): master
      deflicker at the start or end of 46 colour clips; `head` / `tail` set or moved in 25 colour blocks, 14 of them with
      `clamp = true` in `s8_autoLevelsCF` (v132 v140 v141 v156 v173 v186 v187 v189 v195 v199 v201 v205 v206 v207). In 5
      of them the AutoLevels scene split is gone (v138, v158, v175, v191, v199: one `s8_autoLevelsCF` with `head`, since
      the master now levels their starts; the block's comment names the 2025 scenes).
      Side effect of the batch: lifted blacks on the first frames after a levelled start. Fix ("cb", user 2026-12-29,
      `tests\2026-12-29-start-black`): `clamp = true` plus `s8_blackMatchCF(last, ref)` after `s8_autoLevelsCF`: on frames
      0 .. last a toe moves each frame's 2 % luma point to `ref` (luma >= 100 and chroma unchanged), `ref` = the mean 2 % point
      of the following frames, measured once on the clip's chain and written into the block. v158 (13, 19.8), v173 (12,
      23.8), v175 (3, 29), v188 (2, 22.8), v198 (12, 18.4; also `head = 3`), JOB 31.
    - Colour film (129+, float since 2026-12-23; user: port to float before the colour bundles render). The blocks work on
      YUV444PS with every plane in 8-bit units:
      - `s8_yuvF` reads the f;
      - `AdjustColorF`, `s8_exprCF`, `s8_autoLevelsCF` / `s8_levelsCF`, `s8_offsetUVF`, `ConvertYUVMatrixF` replace
        `AdjustColor`, `expr(..., format = "YUV444P8")`, `autolevels` (auto / fixed), `colorYUV(off_u, off_v)` and
        `ConvertYUVMatrix`;
      - `s8_toYUV8` dithers all three planes to 8 bit (ordered).

      Details:
      - GamMac and `Curves` (GradationCurve) stay 8-bit plugins. `AdjustColorF` hands them three 8-bit RGB frames stacked
        vertically: the rounded RGB, its floor and floor + 1. GamMac analyses only the top frame (its window `h` minus the two
        added frames), so its correction is the 8-bit one. The output interpolates between the corrected floor and floor + 1
        by the fraction.
      - `AdjustColorF(..., ana = clip)` (2026-12-27): GamMac analyses `ana` (same offsets, matrix and rounding) and corrects
        the clip with the result; without `ana` bit-identical to before (synthetic check). Used with the d
        (`LSMASHVideoSource(dst_dir + "vNNNd.mp4").s8_yuvF()`) in v191, v209, v210, v212, where the user preferred the 2025
        look: GamMac's correction reacts to fine grain, the 2025 f was a lossy crf-12 encode whose codec noise put grain back
        after SMDegrain, and on the smoother lossless f the steep-lift clips came out 6-16 levels brighter. Not the matrix
        (`tests\2026-12-27-old-look`, NOTES.md, JOB 6 / 6b: on v191 the d analysis lands within ~2 of 2025).
      - Hand colour corrections after GamMac (user 2026-12-27): `bluePoints` (v140–v143, v146; blue 26 → 0, 40 → 7, 48 → 33,
        66 → 57) removes a hard, wrong-looking blue cast in the shadows. 49 blocks end the colour work with
        `s8_offsetUVF` (2025: `colorYUV(off_u, off_v)` after `AdjustColor`; U −10..+4, V −4..+4, mostly warming; set by eye
        where GamMac's own balance didn't look right, simpler than configuring GamMac), applied
        before `ConvertYUVMatrixF`, so in BT.601 terms as tuned. Tuned in 2025 while the 601 output was shown as 709: on
        greys the same offsets now give 1–3 levels more G than were seen then (U −10: G +3.9 instead of +2.1); the shadow
        blue that `bluePoints` treats looks the same within 1.
      - AutoLevels also scales U / V around 128 with the luma's gain (plugin: `128 + trunc((u − 128) · g + 0.5)`).
        `tweak(sat)` multiplies by `round(sat · 4096) / 4096` and rounds down. `s8_q8` reproduces both.
      - The colour blocks keep their `autolevels(filterRadius=9)`: it is their only stretch.
      - Tools (block converter `conv_master.py`, master preparation, tests): `tests\2026-12-23-colour-float\tools` on the
        NAS.
      - Check with `s8_q8 = true` and the 2025 8-bit f:
        - v129–v134 (30 frames) and v140, v146, v254 (gamma 0.7): within 1–4. Within 1 on 99.5–100 % of the pixels; the
          rest comes from the float resize and from RGB rounding on the steep part of v140's blue curve (at most 4–6).
        - v209 and v211 have chroma curves (`ex_u` / `ex_v` multiply U / V − 128 by the ratio of curved to linear luma, up
          to 3). They amplify the 1–2-level rounding differences of `AdjustColorF` to 6–10 (v209's threshold `b_expr`: 23 on
          1 % of the pixels). `s8_exprCF` alone is bit-exact on the same 8-bit input.
      - AutoLevels' `gamma` (only v254): luma = 16 + 219 · t^(1/gamma); chroma unchanged.
      - The plugin's scene detection is not ported (user: a clip is one scene). Where it fired in 2025, the colour block
        splits its `s8_autoLevelsCF` calls at the same frames (`trim` + `trim`):
        - 225-256 v256 starts with two 720p donor frames, and in 2025 the detection made them a scene of their own. Its
          colour block splits the calls at frame 2 (within 4 of 2025; without the split up to 27).
        - 257-288 v258: GamMac makes frame 3 an outlier (Y max 203, neighbours ~165), and the detection gave it its own
          levels. Levelled with its neighbours it would flash (Y mean +15). The first pass is split 0–2 | 3 | 4–14 and
          the second 0–5 | 6 | 7–14 (within 3 of 2025).
        - The other 15: a scan of all 129 colour-section blocks of 129-258 (2026-12-23) compared the 8-bit chain up to
          each `autolevels` call with and without `sceneChgThresh = 255`.
          - Mostly the first frame or two of a shot (camera start) were a scene of their own. Levelled with the next
            frames they would come out up to 31 levels brighter (v191 frame 0).
          - Split where a frame differed by 2 levels or more:

            | bundle  | clip and scenes |
            |---------|-----------------|
            | 129-160 | v138 0-2 \| 3-60; v153 0-2 \| 3 \| 4-9; v154 0-1 \| 2-30 \| 31; v155 0 \| 1-7 \| 8-15 \| 16-36; v158 0 \| 1-39; v160 0 \| 1-8 |
            | 161-192 | v175 0 \| 1-5; v191 0 \| 1-45; v192 0-24 \| 25-35 \| 36-57 |
            | 193-224 | v199 0 \| 1-100 |
            | 225-256 | v232 0-1 \| 2-96; v234 0-1 \| 2-8; v239 0 \| 1-4; v246 0-44 \| 45-79; v252 0 \| 1-90 |

          - Left unsplit: v152, v207 and v236, at most 1.1 levels. Every other block, and v257's second pass, is unaffected.
          - Since the colour batch (2026-12-29) v138, v158, v175, v191 and v199 are unsplit again, with `head` (see the
            start-frame fix above); the other 12 splits stay.
          - The scenes were read from `autolevels(..., debug = true)`, which prints `n:a,b]` on each frame: the frames its
            average uses. Each split was then checked in 8 bit: the plugin per scene with `sceneChgThresh = 255` gives
            output identical to the 2025 call, for all 17 splits including v256 and v258.
          - Float with q8 against 2025 on v155, v191, v192 and v246: within 3–6, mean ≈ 0.
          - Tools: `tests\2026-12-23-colour-float\tools\scn` on the NAS (`gen.py` / `run.sh` scan, `dbg.sh` tiles,
            `hyp.sh` split check).
      - v256 and v257 run `autolevels(filterRadius=9)` before and after the curve, with the same ignore values. Unlike the
        B&W blocks, the second one is a real stretch in 8 bit (about 1 level) and behaves the same in float (v257: share
        ≤ 24 0.80 % vs 0.72 % in 8 bit), so it stays. v258's second one has `ignore_low = 0.03` (deeper blacks) and stays
        too. The two chained passes are slow: each frame of the second reads the first on ±9 frames, which reads its own
        ±9. v256's colour render took 32.5 s/frame (seiki15, 2026-12-24), the other clips of 225-256 about 1.4.
  Colour output is Y 16..235, U = V = 128 (matrix irrelevant, range matters). 001-032 so far: each colour
  block ends with `propSet` `_Matrix`/`_Primaries`/`_Transfer` = 1 (BT.709), `_ColorRange` = 1 (limited)
  — not `propCopy` from the source, which is tagged full range — and `color\render-step.bat` encodes libx265
  `-x265-params lossless=1:bframes=0:keyint=1:range=limited:colormatrix=bt709:colorprim=bt709:transfer=bt709` (about 4× crf 12,
  ~0.57 MB/frame). With B-frames MP4Box writes an edit list and LSMASH (r1194) falls back to 25 fps — all
  older stage mp4s read as 25 fps (harmless: combined forces `assumeFPS(18)`); `--bframes 0` makes them
  read as 18/1 (lossless output is even ~2 % smaller).
- Deshake matrix (001-032 so far, user's choice): to RGB with `ConvertToRGB32FromProps` (s8_functions;
  frame-0 `_Matrix`/`_ColorRange` of the scan = 601 full, Assert if missing), back with `PC.709`, so the
  deshake output is a 601 → 709 conversion. Frame props must survive the batch master, at least on frame 0 (checked
  2026-12-21 on a clip tagged 601 full):
  - AutoLevels drops them;
  - `colorYUV`, even with only `off_y` / `gain_y`, sets `_ColorRange` = 1 (limited), and part 1 would then stretch the
    levels;
  - an RGB round trip with `matrix="PC.709"` (`ExInpaint`) followed by `stackVertical` gives `_Matrix` = 1 (BT.709);
  - `deScratchBlock`, `deflickOverlapped*` and crop keep them.

  Such a block gets the props back with `propCopy` from its source: v1's donor frames in 001-032, and in 065-096
  `propCopy(full.trim(a, b))` at the end of the block. thSAD is hard-coded in
  `template-2.avs` and `sharp\template.avs` (`entries.txt` = clip names only); after regenerating, set
  `v9-2.avs` back to 300 by hand and keep `sharp\v9.avs` (thSAD 300, plain USM 300; the others use `UnsharpMaskPre` 500).
  The deshake `render-step.bat` and `render-step-2.bat` (001-032 so far) encode libx265 `lossless=1:bframes=0:keyint=1:
  range=full:colormatrix=bt709` (about 5× the crf-12 size; part 2 in 12 bit since 2026-12-23, the format comes from the script). Without these flags x265.exe ignored the y4m
  `XCOLORRANGE=FULL`, so the mp4s said tv / matrix unknown, and LSMASH handed the next stage `_ColorRange=1`,
  `_Matrix=2`. Checked 2026-12-16 (v32): frame 0 of all 32 raw clips, v1's donor frame included, is
  `_Matrix` 5 / `_ColorRange` 0 and stays so through the descratch. Part 1 ends with 1 / 0. `vNNNd.mp4` and
  `vNNNf.mp4` are tagged pc / bt709 (primaries and transfer unspecified), and LSMASH reads both as 1 / 0 / 2 / 2.
  SMDegrain ignores the props (`TV_range` defaults to `!IsRGB`).
- Dust and scratch removal (001-032 so far, 2026-12-16; developed in `tests\2026-12-15-spots` on the NAS
  working folder, `NOTES.md` there): `spots.avs` (film root). `deshake\template-1.avs` runs
  `deScratchFilm(source_dir + "vNNN.log").deScratchMC()` on the raw clip before `ConvertToRGB32FromProps`.
  `template-2.avs` runs `spotRemoveMC()` on the deshaked `vNNNd.mp4`, then `Filter` with thSAD 400 (was 900;
  the old value was set high to fight dust). The sharp stage's SMDegrain is also 400. `deScratchFilm` removes long
  scratches that stay on the film while the scene moves: film weave from the line pattern (DePanEstimate),
  scene motion from the pass-1 log (DePan; a `skipped` log line = zero motion). Static shots give no
  evidence and stay untouched. `deScratchMC` handles short scratches with a motion-compensated vote.
  `spotRemoveMC` handles dust and hair. The pass-1 log must match the clip (lines = frames − 1). The
  first and last frame of a clip are compared with the two frames on the available side, with guards (`edgeb` blur,
  `edsad` block match, `edgeValid` border). Since 2026-12-22 (033-064 render: dust kept, grain and motion blotches replaced
  on edge frames; `tests\2026-12-22-edge-dust`) also `edlev` (level match against camera start / stop brightness steps),
  `edtrust` (large sharp specks from a pass without the `edsad` gate) and `edsharp` / `edsize` (large soft detections
  dropped); the other frames are bit-identical to before. Cost, measured on the whole 001-032 bundle (2026-12-17,
  laptop Ryzen 5 PRO 5650U, 2387 frames, `tests\2026-12-16-pipeline\bundle`): part 1 2.1 s/frame, part 2 4.9,
  colour 2.9, sharp 2.3; all four stages 8.0 h (12.1 s/frame), at most ~6 GB RAM per render. The colour figure is
  inflated by keyframe seeking (keyint test in `tests\2026-12-17-keyint`). The split pass 2 is frame-identical to the tested chain (v32;
  `tests\2026-12-16-pipeline`, `NOTES.md` there).
- Colour film (v132 to about v258, and 2 clips in 257-288; prepared on the laptop 2026-12-21, not yet tested on real scans):
  - **`spots.avs`:** the three functions repair only the luma by default; the B&W colour stage keeps only Y. With
    `chroma = true` (YV24), the pixels whose luma is replaced also get new chroma, merged in one step under the same mask:
    - `spotRemoveMC`: the mean of the compensated neighbours' U and V;
    - `deScratchMC`, `deScratchFilm`: the line's chroma profile is subtracted (`scratchChromaFix`).
  - **Synthetic test** (`chroma = false` stays bit-identical to the 2026-12-16 functions):
    - mean chroma error inside dark neutral dust specks 29 → 0.8, inside a film-fixed scratch 11.9 → 0.9;
    - luma unchanged, also under `Prefetch(6)`.
  - **Test caveat:** two `deScratchFilm` instances in one script can disturb each other. In this test, DePan with
    DePanEstimate's weave data differed by up to 147 levels on some frames when two instances were requested irregularly.
    One instance per script, as in the renders, is stable: requests out of order and `Prefetch(6)` give identical output.
    So compare variants in separate scripts.
  - **Colour stage:** the 2025 deshake converted with `PC.709` both ways. The scan's 601 full-range values therefore
    reached the colour stage unchanged. There `AdjustColor` read them as limited range: LSMASH tagged them so, and so does
    `ColorYUV`. Shadows below 16 and highlights above 235 were clipped in its RGB step, and the per-clip values were tuned
    on that reading.
    - With the new 709 full-range intermediate, `AdjustColor` decodes 709 and reads the range as limited. Since
      2026-12-21 it sets `_ColorRange = 1` itself, also for clips without `ou` / `ov`. GamMac then gets the same RGB as
      in 2025 (within 3–5 levels, synthetic test).
    - Since 2026-12-29 `AdjustColorF` reads the f as full range by default (`full = true`; `full = false` = the limited read
      above). User's choice after `tests\2026-12-29-colour-range` (JOB 30): the limited read clipped mostly through the
      chroma (median 0.005 % of the pixels, v139 10 %, v239 3.7 %); with the full read GamMac sees a lower-contrast RGB,
      the rc tone moves by 0.4-2 levels on average, highlights keep their gradation where they clipped. The per-clip
      offsets, curves and GamMac settings are unchanged.
    - Its way back, `ConvertToYV24()`, stays BT.601, so the colour blocks' output is BT.601 limited range.
    - User's choice 2026-12-21: convert it exactly, for one consistent BT.709 film. A block that calls `AdjustColor`
      (all colour clips, all with GamMac) ends with `vNNN = vNNN.ConvertYUVMatrix("Rec601", "Rec709")` before the BT.709
      `propSet` line. `ConvertYUVMatrix` (s8_functions) does it as float Expr, within 1 of AviSynth's float RGB round
      trip. The rejected alternative, tagging unchanged, is what an untagged 2025 film probably showed on a TV (HD is
      assumed BT.709). On saturated synthetic colours the two differ by up to 39 levels in G. To be compared on the TV
      once a colour clip is rendered.
      Checked 2026-12-27 (user in VirtualDub with `tests\2026-12-23-render-129-160\compare.avs`, which hands the viewer
      RGB converted as Rec709 for both sides, so VirtualDub's own YUV matrix doesn't apply: oversaturated reds of the 2025 render look more natural in the new one,
      the red / orange tint shifts slightly). seiki15 measured red areas of v133 v136 v140 v143 v151: shown as 709, the 2025
      reds are R +4..+8, G +1..+8 and chroma +4..+6 above the new ones; each decoded with its own matrix (2025: 601, new: 709)
      they agree within about 1 in R. Greys don't change. So the difference is the matrix fix and the new render is the
      faithful one; mpv (and most likely a TV) shows the untagged 2025 files as 709. The new deep reds are slightly more
      saturated for other reasons (4:4:4 instead of 4:2:0, float chain).
- `DeflickIncrementalInc.avs` — experimental `deFlickOverlappedIncMC`: motion-compensates the reference
  frame onto the target (MVTools `MCompensate`) before deflickering. Not imported anywhere yet.
- `385-411/11214 Bakhtin 02 S8.720p_15.mov.avs` (2019 render script, part 15) and `cmp.avs` are
  leftovers / comparison scripts from the earlier 720p-based workflow, not part of the current pipeline.
