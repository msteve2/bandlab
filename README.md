# VBODA Articulation & Style Lab

A browser-based app for middle school band students that provides **real-time articulation detection** and **style coaching**.

## What it does

- Uses the microphone for live analysis.
- Classifies each note attack as **tenuto, marcato, accent, or staccato**.
- Lets students choose a desired performance style (March, Lyrical, Concert, Jazz/Pop).
- Gives immediate coaching suggestions and a VBODA-style readiness score.

## Run locally

Because browsers block microphone access on `file://`, serve with a local web server:

```bash
python3 -m http.server 8000
```

Then open:

```text
http://localhost:8000
```

## Notes on analysis

This app uses heuristic audio features for educational feedback:

- RMS level (loudness proxy)
- Attack slope (how quickly the note starts)
- Length ratio (note duration vs. note + silence)
- Accent strength (peak lift from note onset)
- Spectral centroid estimate (used to stabilize articulation context)

The output is meant to guide practice and teacher discussion, not to replace adjudication.
