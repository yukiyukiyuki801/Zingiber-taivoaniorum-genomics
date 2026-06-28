#!/usr/bin/env python3
"""Summarize repeat overlap for inversion intervals and breakpoints."""

from __future__ import annotations

import argparse
import csv
from pathlib import Path


def load_bed(path: str):
    rows = []
    with open(path) as handle:
        for line in handle:
            if not line.strip() or line.startswith("#"):
                continue
            parts = line.rstrip("\n").split()
            rows.append((parts[0], int(parts[1]), int(parts[2]), parts[3:] if len(parts) > 3 else []))
    return rows


def overlap_len(a, b) -> int:
    if a[0] != b[0]:
        return 0
    return max(0, min(a[2], b[2]) - max(a[1], b[1]))


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--inversions", required=True)
    parser.add_argument("--repeat-bed", required=True)
    parser.add_argument("--breakpoint-window", type=int, default=1000)
    parser.add_argument("--out", required=True)
    args = parser.parse_args()

    inversions = load_bed(args.inversions)
    repeats = load_bed(args.repeat_bed)
    rows = []
    for inv in inversions:
        inv_id = inv[3][0] if inv[3] else f"{inv[0]}:{inv[1]}-{inv[2]}"
        length = inv[2] - inv[1]
        total = sum(overlap_len(inv, rep) for rep in repeats)
        left = (inv[0], max(0, inv[1] - args.breakpoint_window), inv[1] + args.breakpoint_window, [])
        right = (inv[0], max(0, inv[2] - args.breakpoint_window), inv[2] + args.breakpoint_window, [])
        rows.append(
            {
                "inversion_id": inv_id,
                "chromosome": inv[0],
                "start": inv[1],
                "end": inv[2],
                "length_bp": length,
                "repeat_overlap_bp": total,
                "repeat_fraction": total / length if length else 0,
                "left_breakpoint_repeat": any(overlap_len(left, rep) > 0 for rep in repeats),
                "right_breakpoint_repeat": any(overlap_len(right, rep) > 0 for rep in repeats),
            }
        )

    out = Path(args.out)
    out.parent.mkdir(parents=True, exist_ok=True)
    with out.open("w", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=list(rows[0]), delimiter="\t")
        writer.writeheader()
        writer.writerows(rows)


if __name__ == "__main__":
    main()

