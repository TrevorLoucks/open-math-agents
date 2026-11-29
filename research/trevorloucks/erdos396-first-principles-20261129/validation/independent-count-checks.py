from math import comb

def vp(a,p):
 if a==0: return 10**9
 v=0
 while a%p==0: v+=1; a//=p
 return v

def carries(n,p,L):
 return sum(2*(n%(p**j)) >= p**j for j in range(1,L+1))

def E(p,s,a):
 return sum(carries(x,p,s)<a for x in range(1,p**s) if x%p)

exact=0
hensel=0
repeated=0
for p in [3,5,7,11]:
 for L in range(2,5):
  modulus=p**L
  formula=1+sum(E(p,L-a,a) for a in range(1,L))
  for i in range((p+1)//2):
   direct=sum(carries(n,p,L)<min(vp(n-i,p),L) for n in range(i,modulus,p))
   assert direct==formula,(p,L,i,direct,formula)
   exact+=1
  for c in [-2,-1,1,2]:
   roots=[r for r in range(p) if (r*r+c)%p==0 and (2*r)%p]
   for r in roots:
    images=[(t*t+c)%modulus for t in range(r,modulus,p)]
    assert len(set(images))==p**(L-1)
    assert set(images)==set(range(0,modulus,p))
    direct=sum(carries(n,p,L)<min(vp(n,p),L) for n in images)
    assert direct==formula,(p,L,c,r,direct,formula)
    hensel+=1
for p in [5,13]:
 for L in [2,3]:
  modulus=p**L
  roots=[r for r in range(p) if (r*r+1)%p==0]
  for e in [2,3,4]:
   B=1+sum(min((p-1)*p**(L-s-1),e*E(p,L-s,e*s)) for s in range(1,L))
   for i in [0,1,2]:
    for r in roots:
     bad=0
     for t in range(r,modulus,p):
      s=vp(t*t+1,p)
      if s>=L: bad+=1
      else:
       n=(t*t+1)**e+i
       bad+=carries(n,p,e*s+L-s)<e*s
     assert bad<=B,(p,L,e,i,r,bad,B)
     repeated+=1
print({'exact_truncated_demand_cases':exact,'simple_root_branch_bijection_and_count_cases':hensel,'nonlinear_repeated_root_bound_cases':repeated,'all_passed':True})
