#!/usr/bin/env python3
"""Summarize DELLY inversion support fields from a VCF."""

from __future__ import annotations

import argparse
import csv
from pathlib import Path


def parse_info(info: str) -> dict[str, str]:
    parsed = {}
    for item in info.split(";"):
        if "=" in item:
            key, value = item.split("=", 1)
            parsed[key] = value
        else:
            parsed[item] = "TRUE"
    return parsed


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--vcf", required=True)
    parser.add_argument("--out", required=True)
    args = parser.parse_args()

    rows = []
    samples = []
    with open(args.vcf) as handle:
        for line in handle:
            if line.startswith("##"):
                continue
            if line.startswith("#CHROM"):
                samples = line.rstrip("\n").split("\t")[9:]
                continue
            parts = line.rstrip("\n").split("\t")
            info = parse_info(parts[7])
            fmt = parts[8].split(":") if len(parts) > 8 else []
            gt_i = fmt.index("GT") if "GT" in fmt else None
            called = 0
            alt = 0
            missing = 0
            for sample_field in parts[9:]:
                vals = sample_field.split(":")
                gt = vals[gt_i] if gt_i is not None and gt_i < len(vals) else "./."
                if gt in ("./.", ".|."):
                    missing += 1
                else:
                    called += 1
                    if "1" in gt:
                        alt += 1
            rows.append(
                {
                    "inversion_id": parts[2],
                    "chromosome": parts[0],
                    "start": parts[1],
                    "end": info.get("END", ""),
                    "filter": parts[6],
                    "quality": parts[5],
                    "precise": "PRECISE" in info,
                    "paired_end_support": info.get("PE", ""),
                    "split_read_support": info.get("SR", ""),
                    "called_samples": called,
                    "missing_samples": missing,
                    "alt_samples": alt,
                    "n_samples": len(samples),
                }
            )

    out = Path(args.out)
    out.parent.mkdir(parents=True, exist_ok=True)
    fields = list(rows[0]) if rows else []
    with out.open("w", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=fields, delimiter="\t")
        writer.writeheader()
        writer.writerows(rows)


if __name__ == "__main__":
    main()

