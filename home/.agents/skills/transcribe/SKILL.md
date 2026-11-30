---
name: transcribe
description: Transcribe video or audio from yt-dlp supported URLs or local files using captions, the Groq Whisper API, or local faster-whisper, with caching.
disable-model-invocation: true
---

# Video & Audio Transcription

Transcribe video and audio from URLs (YouTube, Twitch, Vimeo, etc. supported by `yt-dlp`) or local media files (`.mp4`, `.mp3`, `.wav`, etc.).

The script lives next to this file. Run it with the user's arguments:

```bash
~/.agents/skills/transcribe/transcribe $ARGUMENTS
```

Order of sources:
1. Online captions (URLs only): manual captions or original-language auto captions, never machine translations.
2. Groq API (`whisper-large-v3-turbo`) when `GROQ_API_KEY` is set in the environment. Fast; audio is uploaded to Groq.
3. Local `faster-whisper` (`base`) if there is no key or Groq fails. Slow on a laptop CPU. To keep audio local, run with `GROQ_API_KEY=` prefixed.

Transcripts are cached in `~/.cache/video-transcripts/`. Progress messages go to stderr, the transcript to stdout.

## Options

| Option | Description |
|---|---|
| `target` | URL or local file path |
| `--no-timestamps` | Plain text without `[MM:SS]` timestamps |
| `--force-whisper` | Skip online captions and transcribe the audio |
| `--lang <code>` | Language hint (e.g. `en`, `uk`); also picks the caption track |
| `--no-cache` | Ignore the cached transcript and reprocess |

Long transcripts can exceed tool output limits: redirect to a file in the scratchpad and read it in parts.
