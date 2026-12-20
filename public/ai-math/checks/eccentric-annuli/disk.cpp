#include <cassert>
#include <cstdio>
#include <cstdint>
using I=__int128;
using L=int64_t;
const L S=1LL<<40;
// x=i/D; upper=true rounds pivots down and increases the terminal ratio
L count(L i,L D,bool upper){
 if(!i)return 0;
 L N=0, M=(i+D-1)/D+32;
 I p=0;
 for(L j=M;j>=1;--j){
  I a=(I(2)*j*D*S)/i;
  I b=(j==M?(upper?S:0):I(S)*S/p);
  p=a-b+(upper?-2:2);
  if(p==0)p=upper?-1:1;
  if(p<0)N+=2*j-1;
 }
 return N;
}
#include <algorithm>
int main(){
 L peak=0,j=0;
 // Common grid in units of 1/2000, different cell sizes.
 const L D=2000;
 for(L i=D*2;i<D*7500;){
  L h=i<100*D?1:i<300*D?10:i<1000*D?40:100;
  while(100*j<65*(i+h)){
    L l=j<100*D?1:j<300*D?10:j<1000*D?40:100;
    peak=std::max(peak,(j+l)*(j+l)-4*D*D*count(j,D,false));
    j+=l;
  }
  L n=count(i+h,D,true);
  L gap=i*i-4*D*D*n-peak-16*(i+h);
  if(gap<=0)printf("%lld %lld %lld %lld\n",(long long)i,(long long)h,(long long)n,(long long)(1-gap/(4*D*D)));
  i+=h;
 }
 assert(peak==41771690000LL);
 fprintf(stderr,"peak %lld\n",(long long)peak);
}
