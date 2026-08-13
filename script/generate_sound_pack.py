#!/usr/bin/env python3
"""Generate the original 应声 notification sound pack as mono WAV files."""

from __future__ import annotations

import math
import struct
import wave
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
OUTPUT_DIRS = [
    ROOT / "Assets" / "Sounds-Source" / "yingsheng-pack",
    ROOT / "Resources" / "Sounds" / "yingsheng-pack",
]
SAMPLE_RATE = 44_100

# Each note is (frequency Hz, duration seconds, relative amplitude).
CUES = {
    "start": [(523.25, 0.12, 0.55), (659.25, 0.18, 0.48)],
    "continue": [(659.25, 0.10, 0.38), (783.99, 0.13, 0.34)],
    "success": [(523.25, 0.11, 0.46), (659.25, 0.11, 0.48), (783.99, 0.24, 0.44)],
    "end": [(587.33, 0.13, 0.42), (392.00, 0.24, 0.38)],
    "need": [(698.46, 0.13, 0.46), (698.46, 0.08, 0.0), (880.00, 0.20, 0.42)],
}


def envelope(position: int, length: int) -> float:
    attack = max(1, int(length * 0.08))
    release = max(1, int(length * 0.35))
    if position < attack:
        return position / attack
    if position >= length - release:
        return max(0.0, (length - position - 1) / release)
    return 1.0


def render(notes: list[tuple[float, float, float]]) -> bytes:
    samples: list[int] = []
    phase = 0.0
    for frequency, duration, amplitude in notes:
        length = int(duration * SAMPLE_RATE)
        for index in range(length):
            if amplitude == 0:
                value = 0.0
            else:
                phase += 2 * math.pi * frequency / SAMPLE_RATE
                fundamental = math.sin(phase)
                overtone = 0.16 * math.sin(phase * 2.01)
                value = amplitude * envelope(index, length) * (fundamental + overtone)
            samples.append(int(max(-1.0, min(1.0, value)) * 32767))
    return b"".join(struct.pack("<h", sample) for sample in samples)


def main() -> None:
    for directory in OUTPUT_DIRS:
        directory.mkdir(parents=True, exist_ok=True)
        for name, notes in CUES.items():
            path = directory / f"{name}.wav"
            with wave.open(str(path), "wb") as audio:
                audio.setnchannels(1)
                audio.setsampwidth(2)
                audio.setframerate(SAMPLE_RATE)
                audio.writeframes(render(notes))
            print(f"Wrote {path}")


if __name__ == "__main__":
    main()
