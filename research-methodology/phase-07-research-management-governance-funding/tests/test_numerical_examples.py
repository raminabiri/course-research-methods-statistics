"""Numerical regression checks for synthetic Phase 07 examples."""
import random
import statistics
import unittest
from statsmodels.stats.multitest import multipletests
from statsmodels.stats.proportion import proportion_confint

class Phase07Tests(unittest.TestCase):
    def test_pert(self):
        rng = random.Random(42)
        def pert(a,m,b):
            return a+(b-a)*rng.betavariate(1+4*(m-a)/(b-a),1+4*(b-m)/(b-a))
        durations = []
        critical = 0
        for _ in range(10000):
            a,b,c,d = pert(1,2,4),pert(2,3,7),pert(2,4,12),pert(1,1,3)
            durations.append(a+max(b,c)+d)
            critical += c>b
        self.assertAlmostEqual(statistics.mean(durations),8.7050938258,places=6)
        self.assertAlmostEqual(statistics.quantiles(durations,n=100)[79],10.1254892287,places=6)
        self.assertAlmostEqual(sum(x<=10 for x in durations)/10000,.783)
        self.assertAlmostEqual(critical/10000,.7652)
    def test_fwer(self):
        rng = random.Random(42)
        empirical = sum(min(rng.random() for _ in range(20))<.05 for _ in range(100000))/100000
        self.assertLess(abs(empirical-(1-.95**20)),.01)
    def test_multiple_testing(self):
        p = [.001,.008,.012,.025,.04,.08]
        for method,expected in zip(["bonferroni","holm","fdr_bh","fdr_by"],[2,3,5,1]):
            self.assertEqual(int(multipletests(p,method=method)[0].sum()),expected)
    def test_wilson(self):
        lo,hi = proportion_confint(24,30,method="wilson")
        self.assertAlmostEqual(lo,.6269430359,places=6)
        self.assertAlmostEqual(hi,.9049489282,places=6)
    def test_evm(self):
        self.assertAlmostEqual(600/(240/280),700)
    def test_budget(self):
        self.assertEqual(sum([80,100,30,20])+180*.1,248)

if __name__ == "__main__":
    unittest.main()
