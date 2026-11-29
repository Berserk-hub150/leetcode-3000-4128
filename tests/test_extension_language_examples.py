"""Executable regression examples for the Python 2-compatible native variants.
These tests execute on Python 3; they are not LeetCode judge submissions.
"""
import runpy
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

def solution(n):
    return runpy.run_path(str(ROOT / "problems" / str(n) / "python2.py"))["Solution"]()

class TestExtensionLanguageExamples(unittest.TestCase):
    def test_digit_sum_exhaustive(self):
        for n in range(1, 6):
            expected = {}
            for value in range(10 ** n):
                expected[sum(map(int, str(value)))] = value
            for s in range(101):
                self.assertEqual(solution(4000).largestInteger(n, s), expected.get(s, -1))

    def test_time_series(self):
        solve = solution(4001).aggregateTimeSeries
        self.assertEqual(solve([[1, 3], [4, 1]], [[2, 2], [5, 2]]), [[1, 5], [2, 3], [4, 3], [5, 2]])
        self.assertEqual(solve([[1, 5], [3, 1]], [[2, 2]]), [[1, 7], [2, 3], [3, 1]])
        self.assertEqual(solve([[1, 5]], [[1000000000, 2]]), [[1, 7], [1000000000, 2]])
        self.assertEqual(solve([[1, 1000000000]], [[1, 1000000000]]), [[1, 2000000000]])
