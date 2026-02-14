# The Cuboctahedral Heart

<p align="center">
  <img src="cubeOcta_Packing_orbit.gif" alt="360-degree orbit around a cuboctahedral molecule packing" width="480">
</p>

[![Open in MATLAB Online](https://www.mathworks.com/images/responsive/global/open-in-matlab-online.svg)](https://matlab.mathworks.com/open/github/v1?repo=miloslav-git/cuboctahedral-heart&file=animateOrbit.m)

A 360-degree camera orbit around the maximally dense P2&#8321;/c cuboctahedral molecule packing -- a configuration whose silhouette happens to resemble a heart.

This animation was created with the [OpenCode](https://opencode.ai) AI coding agent running the [Claude Opus 4.6](https://en.wikipedia.org/wiki/Claude_(language_model)#Claude_Opus_4.6) model by Anthropic.

## Associated Blog Post

This repository accompanies the blog post:

> [**The Cuboctahedral Heart: A Valentine for Lina**](https://milotorda.net/the-cuboctahedral-heart-a-valentine-for-lina/)

## How to Run

### Requirements

- **MATLAB** R2025b or later (with OpenGL renderer)
- **ffmpeg** (for automatic GIF conversion; optional if you only need the MP4)

### Usage

Open MATLAB in the directory containing both `animateOrbit.m` and `cubeOcta_Packing.fig`, then run:

```matlab
>> animateOrbit
```

The script will:

1. Open `cubeOcta_Packing.fig` and lock the saved camera state
2. Render a full 360-degree horizontal orbit (360 frames at 60 fps = 6 seconds)
3. Write `cubeOcta_Packing_orbit.mp4`
4. Call ffmpeg to convert the MP4 to a looped GIF (`cubeOcta_Packing_orbit.gif`)

### Output

| File | Resolution | Frame Rate | Size |
|------|-----------|------------|------|
| `cubeOcta_Packing_orbit.mp4` | 3840 x 2764 (Retina 2x) | 60 fps | ~110 MB |
| `cubeOcta_Packing_orbit.gif` | 480 px wide | 20 fps | ~3 MB |

## License

Copyright (c) 2026 Miloslav Torda
