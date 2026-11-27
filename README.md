# MMME3079 orbital simulation files

**P1 · GMAT.** Open an assessed `.script` file in GMAT R2026a and select **Run**. Start with [the one-day case](GMAT/numerical/twobody_day.script) for the one-day baseline. GMAT writes the state report to its output directory.

| Question | Assessed scripts |
|---|---|
| Q1 · One-day orbit and inclination comparison | `twobody_day.script`, `inclination516_day.script` |
| Q2 · One period and three days | `twobody_period.script`, `twobody_3day.script` |
| Q3 · Perturbations and the low-altitude case | `twobody_3day.script`, `j2_3day.script`, `drag_3day.script`, `eol_250km.script` |

The numerical cases are in [GMAT/numerical](GMAT/numerical). Six [native-view scripts](GMAT/native-views) reproduce the GMAT views used in the report.

**P2 · MATLAB.** Place [count_asteroids.m](MATLAB/count_asteroids.m) and the supplied `Spacecraft_Image.png` in the same folder. The image is in the P2 Moodle materials and in the MATLAB folder of the ZIP embedded in the original report PDF. Set the MATLAB Current Folder to that folder and run `count_asteroids`. The expected Command Window output is `Number of detected objects: 3`.
