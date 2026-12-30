import sys
import unittest
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "labs"))
from bias_analysis import corrected_prevalence, evalue, selection_adjusted_or

class BiasLabTests(unittest.TestCase):
    def test_prevalence(self):
        self.assertAlmostEqual(corrected_prevalence(.30,.85,.95), .3125)
    def test_perfect_test(self):
        self.assertAlmostEqual(corrected_prevalence(.3,1,1), .3)
    def test_invalid_test(self):
        with self.assertRaises(ValueError):
            corrected_prevalence(.3,.5,.5)
    def test_incompatible_prevalence(self):
        with self.assertRaises(ValueError):
            corrected_prevalence(.01,.85,.95)
    def test_evalue(self):
        self.assertAlmostEqual(evalue(2), 3.414213562373095)
        self.assertAlmostEqual(evalue(.5), evalue(2))
        self.assertEqual(evalue(1),1)
    def test_invalid_rr(self):
        for x in [0,-1,float("nan"),float("inf")]:
            with self.assertRaises(ValueError):
                evalue(x)
    def test_selection(self):
        self.assertAlmostEqual(selection_adjusted_or(3.75,.9,.4,.6,.5),2)
    def test_zero_selection(self):
        with self.assertRaises(ValueError):
            selection_adjusted_or(2,0,.4,.6,.5)
    def test_invalid_probability(self):
        with self.assertRaises(ValueError):
            selection_adjusted_or(2,1.1,.4,.6,.5)

if __name__ == "__main__":
    unittest.main()
