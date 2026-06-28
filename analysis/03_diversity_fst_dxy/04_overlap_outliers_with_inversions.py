#!/usr/bin/env python3
"""Count inversion intervals overlapping divergence outlier windows."""

from __future__ import annotations

import argparse
import csv
from pathlib import Path


def load_bed(path: str) -> list[tuple[str, int, int, list[str]]]:
    rows = []
    with open(path) as handle:
        for line in handle:
            if not line.strip() or line.startswith("#"):
                continue
            parts = line.rstrip("\n").split()
            rows.append((parts[0], int(parts[1]), int(parts[2]), parts[3:]))
    return rows


def overlap(a: tuple[str, int, int, list[str]], b: tuple[str, int, int, list[str]]) -> bool:
    return a[0] == b[0] and a[1] < b[2] and b[1] < a[2]


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--windows", required=True)
    parser.add_argument("--inversions", required=True)
    parser.add_argument("--label", default="comparison")
    parser.add_argument("--out", required=True)
    args = parser.parse_args()

    windows = load_bed(args.windows)
    inversions = load_bed(args.inversions)

    out = Path(args.out)
    out.parent.mkdir(parents=True, exist_ok=True)
    with out.open("w", newline="") as handle:
        fields = ["comparison", "inversion_id", "chromosome", "start", "end", "overlaps_outlier"]
        writer = csv.DictWriter(handle, fieldnames=fields, delimiter="\t")
        writer.writeheader()
        for inv in inversions:
            inv_id = inv[3][0] if inv[3] else f"{inv[0]}:{inv[1]}-{inv[2]}"
            writer.writerow(
                {
                    "comparison": args.label,
                    "inversion_id": inv_id,
                    "chromosome": inv[0],
                    "start": inv[1],
                    "end": inv[2],
                    "overlaps_outlier": any(overlap(inv, win) for win in windows),
                }
            )


if __name__ == "__main__":
    main()

