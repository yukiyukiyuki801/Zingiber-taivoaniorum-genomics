#!/usr/bin/env python3
"""Create VCFs containing SNPs inside retained inversion intervals."""

from __future__ import annotations

import argparse
import csv
import subprocess
from pathlib import Path


def load_inversions(path: str) -> list[dict[str, str]]:
    rows = []
    with open(path) as handle:
        for i, line in enumerate(handle, start=1):
            if not line.strip() or line.startswith("#"):
                continue
            parts = line.rstrip("\n").split()
            rows.append(
                {
                    "chrom": parts[0],
                    "start": str(int(parts[1]) + 1),
                    "end": parts[2],
                    "id": parts[3] if len(parts) > 3 else f"INV{i:05d}",
                }
            )
    return rows


def run(cmd: list[str]) -> None:
    subprocess.run(cmd, check=True)


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--vcf", required=True)
    parser.add_argument("--inversions", required=True)
    parser.add_argument("--out-dir", required=True)
    parser.add_argument("--min-snps", type=int, default=50)
    args = parser.parse_args()

    out_dir = Path(args.out_dir)
    out_dir.mkdir(parents=True, exist_ok=True)
    summary = []

    all_regions = []
    for inv in load_inversions(args.inversions):
        region = f"{inv['chrom']}:{inv['start']}-{inv['end']}"
        all_regions.extend(["-r", region])
        out_vcf = out_dir / f"{inv['id']}.vcf.gz"
        run(["bcftools", "view", *["-r", region], "-Oz", "-o", str(out_vcf), args.vcf])
        run(["tabix", "-f", "-p", "vcf", str(out_vcf)])
        count = int(subprocess.check_output(["bcftools", "view", "-H", str(out_vcf)]).decode().count("\n"))
        summary.append({"inversion_id": inv["id"], "region": region, "vcf": str(out_vcf), "n_snps": count})

    pooled = out_dir / "all_retained_inversions.pooled.vcf.gz"
    run(["bcftools", "view", *all_regions, "-Oz", "-o", str(pooled), args.vcf])
    run(["tabix", "-f", "-p", "vcf", str(pooled)])

    with (out_dir / "inversion_vcfs.tsv").open("w", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=["inversion_id", "region", "vcf", "n_snps"], delimiter="\t")
        writer.writeheader()
        writer.writerows(summary)


if __name__ == "__main__":
    main()

