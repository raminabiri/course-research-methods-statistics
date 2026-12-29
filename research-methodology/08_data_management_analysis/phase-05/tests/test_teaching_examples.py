"""Independent arithmetic regression checks; standard library only."""
import math
import unittest

class TeachingExamples(unittest.TestCase):
    def test_prevalence(self):
        self.assertAlmostEqual((.30+.95-1)/(.85+.95-1), .3125)
        self.assertAlmostEqual((.20+.90-1)/(.80+.90-1), 1/7)
    def test_selection(self):
        self.assertAlmostEqual(.9*.5/(.4*.6), 1.875)
    def test_interaction(self):
        self.assertAlmostEqual(.5-.3-.2+.1, .1)
        self.assertAlmostEqual(5-3-2+1, 1)
    def test_multiplicity(self):
        self.assertAlmostEqual(1-.95**10, .4012630607616213)
    def test_evalue(self):
        self.assertAlmostEqual(1.5+math.sqrt(1.5*.5), 2.3660254037844384)
        self.assertAlmostEqual(2+math.sqrt(2), 3.414213562373095)

if __name__ == "__main__":
    unittest.main()
