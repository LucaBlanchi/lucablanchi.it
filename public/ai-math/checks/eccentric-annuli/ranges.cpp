#include <cassert>
#include <cstdio>
#include <cstdint>
using I=__int128;
using L=long long;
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
 L last=-1, k[5000], b[5000],sz=0;
 for(L j=0;j<110000;++j){
  L r=count(j,2000,false);
  assert(last<=r);if(last!=r){assert(sz<5000);k[sz++]=r;last=r;}
  b[sz-1]=j+1;
 }
 L i,h,n,q;
 while(scanf("%lld%lld%lld%lld",&i,&h,&n,&q)==4){
  assert(i<160000 && h==1);
  for(int l=0;l<sz && k[l]<n;l++){
   L y=std::min(b[l],(65*(i+h)+99)/100);
   // Upper y for this count. Skip segments starting beyond the cutoff.
   if(l && 100*b[l-1]>65*(i+h))break;
   L gap=i*i-y*y-16*(i+h)-16000000*(n-k[l]);
   if(gap<=0)printf("%lld %lld %lld %lld\n",i,n,k[l],1-gap/16000000);
  }
 }
}
