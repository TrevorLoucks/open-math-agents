// Independent finite diagnostic: prime stripping, then bounded-divisor checks.
// Unlike check-relative-window.ts, this does not generate the triple-product set.
// All calculations fit in 64-bit integers. This is not a Lean certificate.
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using U=std::uint64_t;
bool triple(U n,U y){
  const U need=2*y*y;
  for(U a=1;a<=y;a++)if(n%a==0){
    U na=n/a;
    for(U b=1;b<=y;b++)if(na%b==0){
      U nb=na/b;
      U lo=(need+a*b-1)/(a*b);
      for(U c=lo;c<=y;c++)if(nb%c==0)return true;
    }
  }
  return false;
}
int main(int argc,char**argv){
  U y=argc>1?std::strtoull(argv[1],nullptr,10):359;
  if(y<2||y>400)return 2;
  U lo=y*y*y+9,hi=2*y*y*y-9;
  std::vector<unsigned> ps;
  for(unsigned p=2;p<=y;p++){
    bool prime=true;for(unsigned q:ps){if(q*q>p)break;if(p%q==0){prime=false;break;}}
    if(prime)ps.push_back(p);
  }
  std::vector<std::uint32_t> rem(hi+1);
  std::iota(rem.begin(),rem.end(),0U);
  for(unsigned p:ps)for(U n=p;n<=hi;n+=p){auto&r=rem[n];while(r%p==0)r/=p;}
  U smoothEven=0,smoothAll=0,actualAll=0;
  std::vector<U> examples;
  for(U m=lo;m<=hi;m++){
    bool even=true;for(unsigned i=0;i<9;i+=2)if(rem[m-i]!=1){even=false;break;}
    if(!even)continue;
    smoothEven++;
    bool all=true;for(unsigned i=1;i<9;i+=2)if(rem[m-i]!=1){all=false;break;}
    if(!all)continue;
    smoothAll++;
    for(unsigned i=0;i<9;i++)if(!triple(m-i,y)){all=false;break;}
    if(all){actualAll++;if(examples.size()<20)examples.push_back(m);}
  }
  U witness=47334876;
  std::cout<<"{\"Y\":"<<y<<",\"from\":"<<lo<<",\"to\":"<<hi<<",\"primes\":"<<ps.size()<<",\"smoothEvenCount\":"<<smoothEven<<",\"smoothAllCount\":"<<smoothAll<<",\"actualAllCount\":"<<actualAll<<",\"witnessOffsets\":[";
  for(unsigned i=0;i<9;i++){if(i)std::cout<<',';std::cout<<(triple(witness-i,y)?"true":"false");}
  std::cout<<"],\"allExamples\":[";for(unsigned i=0;i<examples.size();i++){if(i)std::cout<<',';std::cout<<examples[i];}std::cout<<"]}\n";
}
