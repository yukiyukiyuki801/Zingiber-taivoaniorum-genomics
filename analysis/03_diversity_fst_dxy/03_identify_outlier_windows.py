#!/usr/bin/env python3
"""Write top-quantile pixy windows as BED."""

from __future__ import annotations

import argparse
import csv
from pathlib import Path


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--pixy-table", required=True)
    parser.add_argument("--metric", required=True, help="Example: avg_wc_fst or avg_dxy")
    parser.add_argument("--quantile", type=float, default=0.95)
    parser.add_argument("--out", required=True)
    args = parser.parse_args()

    rows = []
    with open(args.pixy_table, newline="") as handle:
        reader = csv.DictReader(handle, delimiter="\t")
        for row in reader:
            value = row.get(args.metric, "NA")
            if value in ("", "NA", "nan"):
                continue
            row["_metric"] = float(value)
            rows.append(row)

    values = sorted(r["_metric"] for r in rows)
    cutoff = values[int((len(values) - 1) * args.quantile)]

    out = Path(args.out)
    out.parent.mkdir(parents=True, exist_ok=True)
    with out.open("w", newline="") as handle:
        writer = csv.writer(handle, delimiter="\t")
        for row in rows:
            if row["_metric"] >= cutoff:
                writer.writerow([row["chromosome"], row["window_pos_1"], row["window_pos_2"], f"{row['_metric']:.8g}"])


if __name__ == "__main__":
    main()

