#!/usr/bin/env python3
"""Build a cleaned Zingiber sample metadata table from the working name file."""

from __future__ import annotations

import argparse
import csv
from pathlib import Path


ALIASES = {
    "Z.taivoaniorum": "Z. taivoanorum",  # raw label (former spelling)
    "Z.taivoanorum": "Z. taivoanorum",
    "Z.shuanglongense": "Z. shuanglongense",
    "Z.chengii": "Z. chengii",
}


def clean_species(value: str) -> str:
    value = value.strip()
    return ALIASES.get(value, value)


def parse_gps(value: str) -> tuple[str, str]:
    lat, lon = [x.strip() for x in value.split(",")]
    return lat, lon


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--name-raw", required=True, help="Tab-delimited name_raw file.")
    parser.add_argument("--out", required=True, help="Output TSV.")
    args = parser.parse_args()

    out = Path(args.out)
    out.parent.mkdir(parents=True, exist_ok=True)

    with open(args.name_raw, newline="") as handle, out.open("w", newline="") as output:
        reader = csv.reader(handle, delimiter="\t")
        next(reader)
        fields = ["raw_id", "sample_id", "species", "locality", "latitude", "longitude"]
        writer = csv.DictWriter(output, fieldnames=fields, delimiter="\t")
        writer.writeheader()
        for row in reader:
            if len(row) < 11:
                continue
            latitude, longitude = parse_gps(row[3])
            writer.writerow(
                {
                    "raw_id": row[0].strip(),
                    "sample_id": row[5].strip(),
                    "species": clean_species(row[10]),
                    "locality": row[2].strip(),
                    "latitude": latitude,
                    "longitude": longitude,
                }
            )


if __name__ == "__main__":
    main()
