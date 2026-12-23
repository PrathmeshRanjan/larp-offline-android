#!/usr/bin/env python3
"""Render the public scorecard using Matplotlib."""

import csv
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

ROOT = Path(__file__).resolve().parent
BACKGROUND = "#0c1322"
INK = "#e9f4ff"
MUTED = "#aabbd3"
ACCENT = "#59e3b7"
LABELS = {
    "Trelis Tara Q5_1 Android lab build": ("Tara Q5_1", (-8, -12)),
    "Maya Transcribe INT8 lab export": ("Maya INT8", (6, -17)),
    "Oriserve Apex INT8": ("Apex INT8", (6, -13)),
    "Nemotron 3.5 ASR Streaming 0.6B INT8": ("Nemotron INT8", (7, -9)),
    "IndicConformer 120M Hindi INT8": ("IndicConformer 120M", (-8, 13)),
    "Shruti INT4": ("Shruti INT4", (8, -9)),
}


def main():
    with (ROOT / "stt-edge40.csv").open(encoding="utf-8-sig", newline="") as source:
        rows = list(csv.DictReader(source))
    fig, ax = plt.subplots(figsize=(10, 5.4), facecolor=BACKGROUND)
    ax.set_facecolor(BACKGROUND)
    fig.text(.105, .94, "Offline speech inference on one Android phone", color=INK, fontsize=18, weight="bold")
    fig.text(.105, .89, "19 configurations   /   Motorola Edge 40   /   fresh process per clip",
             color=MUTED, fontsize=10.5)
    for row in rows:
        name = row["checkpoint"]
        error = float(row["translit_wer_pct"])
        seconds = float(row["median_s"])
        actions = int(row["action_clips_pass"])
        finalist = name.startswith(("Trelis Tara", "Maya Transcribe"))
        color = ACCENT if finalist else "#93a8ca"
        size = 45 + 21 * actions
        ax.scatter(seconds, error, s=size, color=color, alpha=.95 if finalist else .65,
                   edgecolors=BACKGROUND, linewidth=.8, zorder=3 if finalist else 2)
        if name in LABELS:
            label, offset = LABELS[name]
            ax.annotate(f"{label} · {actions}/10", (seconds, error), xytext=offset,
                        textcoords="offset points", ha="right" if offset[0] < 0 else "left",
                        color=INK, fontsize=9)
    ax.set_xscale("log")
    ax.set_xlim(.36, 93)
    ax.set_ylim(0, 94)
    ax.set_xticks([.5, 1, 2, 5, 10, 20, 50], ["0.5", "1", "2", "5", "10", "20", "50"])
    ax.set_xlabel("Median model load + inference wall time (seconds, log scale)", color=MUTED, labelpad=10)
    ax.set_ylabel("Transliteration-folded word error rate (%)", color=MUTED, labelpad=9)
    ax.tick_params(colors=MUTED, length=0)
    ax.grid(color="#26354c", linewidth=.65)
    ax.set_axisbelow(True)
    for spine in ax.spines.values():
        spine.set_color("#26354c")
    fig.text(.105, .055, "Larger dots preserved more action-critical details. Green marks the two models we took forward.",
             color=MUTED, fontsize=9.5)
    fig.subplots_adjust(left=.105, right=.965, top=.83, bottom=.19)
    fig.savefig(ROOT / "stt-edge40.png", dpi=180, metadata={"Software": "Matplotlib"})


if __name__ == "__main__":
    main()
