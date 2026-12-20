"""Print total expenses per category from a CSV file."""

import argparse
import csv
from collections import defaultdict
from decimal import Decimal


def load_rows(path, month=None):
    """Yield (category, amount) pairs, optionally only for one YYYY-MM month."""
    # utf-8-sig drops the byte order mark that Excel adds to CSV exports.
    with open(path, newline="", encoding="utf-8-sig") as f:
        for row in csv.DictReader(f):
            if month is None or row["date"].startswith(month + "-"):
                yield row["category"], Decimal(row["amount"])


def totals(rows):
    """Sum amounts per category."""
    result = defaultdict(Decimal)
    for category, amount in rows:
        result[category] += amount
    return dict(result)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("csv_file")
    parser.add_argument("--month", help="only include this month, as YYYY-MM")
    args = parser.parse_args()
    for category, amount in sorted(totals(load_rows(args.csv_file, args.month)).items()):
        print(f"{category:<12} {amount:>10.2f}")


if __name__ == "__main__":
    main()
