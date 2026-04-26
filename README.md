# Music Mentor Studio

A single-page app that builds 5-minute music-education lesson videos with:

- Structured topic-driven lesson scenes.
- Smooth scene transitions in a 16:9 canvas video.
- Professional-sounding browser voiceover preview (Web Speech API).
- Soft royalty-free generated background music (procedural synth pad).
- In-browser recording/export to downloadable `.mp4`.

## Run

Open `index.html` in a modern browser (Chrome/Edge recommended).

## How to use

1. Enter a lesson topic, audience, and outcomes.
2. Click **Build 5-Min Lesson**.
3. Optionally click **Play Voiceover** to preview narration.
4. Click **Record MP4** to render and capture the lesson.
5. Download the generated video when recording completes.

## Notes

- Total lesson runtime is fixed at 5 minutes.
- Background music is generated inside the app, so it is royalty-free.
- Voice quality depends on installed system/browser voices.
- If the browser records as WebM, the app auto-converts it to MP4 using ffmpeg.wasm before enabling download.
