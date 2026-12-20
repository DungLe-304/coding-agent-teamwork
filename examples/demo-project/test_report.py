import os
import tempfile
import unittest
from decimal import Decimal

from report import load_rows, totals


class ReportTest(unittest.TestCase):
    def write_csv(self, text, encoding="utf-8"):
        handle, path = tempfile.mkstemp(suffix=".csv")
        self.addCleanup(os.remove, path)
        with open(handle, "w", encoding=encoding) as f:
            f.write(text)
        return path

    def test_totals_are_exact(self):
        rows = [("food", Decimal("0.10"))] * 3
        self.assertEqual(totals(rows), {"food": Decimal("0.30")})

    def test_month_filter(self):
        path = self.write_csv("date,category,amount\n2026-11-30,food,1\n2026-12-01,food,2\n")
        self.assertEqual(list(load_rows(path, "2026-12")), [("food", Decimal("2"))])

    def test_excel_byte_order_mark(self):
        path = self.write_csv("date,category,amount\n2026-12-01,food,2\n", "utf-8-sig")
        self.assertEqual(list(load_rows(path, "2026-12")), [("food", Decimal("2"))])


if __name__ == "__main__":
    unittest.main()
