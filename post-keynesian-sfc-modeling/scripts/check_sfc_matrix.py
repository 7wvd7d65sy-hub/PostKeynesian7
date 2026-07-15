#!/usr/bin/env python3
"""Check row and column consistency for simple SFC CSV matrices."""

from __future__ import annotations

import argparse
import csv
import re
from collections import Counter
from decimal import Decimal, InvalidOperation
from pathlib import Path


TERM_RE = re.compile(r"([+-]?)([A-Za-z_][A-Za-z0-9_]*|\d+(?:\.\d+)?)")


def parse_cell(value: str) -> tuple[Decimal, Counter[str]]:
    text = value.strip().replace(" ", "")
    if not text or text == "0":
        return Decimal("0"), Counter()

    # Normalize "A-B" into "+A-B" token handling.
    if text[0] not in "+-":
        text = "+" + text

    numeric = Decimal("0")
    symbolic: Counter[str] = Counter()
    consumed = ""

    for match in TERM_RE.finditer(text):
        sign_text, token = match.groups()
        sign = Decimal("-1") if sign_text == "-" else Decimal("1")
        consumed += match.group(0)
        try:
            numeric += sign * Decimal(token)
        except InvalidOperation:
            symbolic[token] += int(sign)

    if consumed != text:
        raise ValueError(f"Unsupported expression: {value!r}")

    return numeric, symbolic


def add_totals(
    left: tuple[Decimal, Counter[str]], right: tuple[Decimal, Counter[str]]
) -> tuple[Decimal, Counter[str]]:
    numeric = left[0] + right[0]
    symbolic = Counter(left[1])
    symbolic.update(right[1])
    return numeric, symbolic


def is_zero(total: tuple[Decimal, Counter[str]]) -> bool:
    return total[0] == 0 and all(amount == 0 for amount in total[1].values())


def format_total(total: tuple[Decimal, Counter[str]]) -> str:
    numeric, symbolic = total
    parts: list[str] = []
    if numeric:
        parts.append(str(numeric))
    for name, amount in sorted(symbolic.items()):
        if amount:
            parts.append(f"{amount:+d}{name}")
    return " ".join(parts) if parts else "0"


def read_matrix(path: Path) -> tuple[list[str], list[tuple[str, list[tuple[Decimal, Counter[str]]]]]]:
    with path.open(newline="", encoding="utf-8-sig") as handle:
        reader = csv.reader(handle)
        rows = list(reader)

    if not rows or len(rows[0]) < 2:
        raise ValueError("CSV must contain a label column plus at least one numeric column.")

    headers = [cell.strip() for cell in rows[0][1:]]
    matrix = []
    for index, row in enumerate(rows[1:], start=2):
        if len(row) != len(headers) + 1:
            raise ValueError(f"Row {index} has {len(row)} columns; expected {len(headers) + 1}.")
        label = row[0].strip() or f"row_{index}"
        matrix.append((label, [parse_cell(cell) for cell in row[1:]]))
    return headers, matrix


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("csv_path", type=Path)
    parser.add_argument("--rows", action="store_true", help="Check each row sums to zero.")
    parser.add_argument("--cols", action="store_true", help="Check each column sums to zero.")
    args = parser.parse_args()

    check_rows = args.rows or not args.cols
    check_cols = args.cols

    headers, matrix = read_matrix(args.csv_path)
    failures = 0

    if check_rows:
        for label, cells in matrix:
            total = (Decimal("0"), Counter())
            for cell in cells:
                total = add_totals(total, cell)
            if not is_zero(total):
                failures += 1
                print(f"ROW FAIL {label}: {format_total(total)}")

    if check_cols:
        for col_index, header in enumerate(headers):
            total = (Decimal("0"), Counter())
            for _, cells in matrix:
                total = add_totals(total, cells[col_index])
            if not is_zero(total):
                failures += 1
                print(f"COL FAIL {header}: {format_total(total)}")

    if failures:
        print(f"FAILED: {failures} imbalance(s) found.")
        return 1

    print("OK: requested SFC matrix checks passed.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
