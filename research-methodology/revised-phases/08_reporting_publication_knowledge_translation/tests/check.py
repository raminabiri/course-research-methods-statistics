from math import sqrt, exp, log, ceil, isclose
import unittest
class Checks(unittest.TestCase):
    def rr(self,a,n,c,m):
        p,q=a/n,c/m
        rr=p/q
        se=sqrt(1/a-1/n+1/c-1/m)
        return rr,exp(log(rr)-1.95996398454*se),exp(log(rr)+1.95996398454*se),ceil(1/(q-p))
    def test_recovery(self):
        for x,y in zip(self.rr(482,2104,1110,4321),(.8917899839002501,.8123020329290432,.9790562415769296,36)): self.assertAlmostEqual(x,y)
    def test_sprint(self):
        for x,y in zip(self.rr(243,4678,319,4683),(.7625696751686343,.6485903778894728,.8965789954810165,62)): self.assertAlmostEqual(x,y)
    def test_journals(self):
        self.assertEqual([sum(x*y for x,y in zip(s,[15,25,20,30,10]))/100 for s in [[95,90,90,40,60],[80,95,75,90,75],[70,85,80,100,90]]],[72.75,85.25,86.75])
    def test_fit(self):
        self.assertAlmostEqual(33/60,.55)
        self.assertAlmostEqual(11/16,.6875)
        self.assertAlmostEqual(22/44,.5)
        self.assertAlmostEqual(1.44/2.44,.5901639344262295)
    def test_metrics(self):
        c=[120,45,28,17,10,7,5,3,1]
        self.assertEqual(sum(c),236)
        self.assertEqual(sum(x>=i for i,x in enumerate(c,1)),6)
    def test_kappa(self):
        self.assertAlmostEqual((.85-.56)/(1-.56),.6590909090909091)
    def test_brier(self):
        self.assertAlmostEqual(sum((p-y)**2 for p,y in zip([.1,.2,.8,.9],[0,1,1,1]))/4,.175)
    def test_standardization(self):
        self.assertAlmostEqual(.45/.55,.8181818181818182)
if __name__=='__main__': unittest.main(verbosity=2)
