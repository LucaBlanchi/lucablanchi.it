#include <algorithm>
#include <cassert>
#include <cstdio>
using namespace std;
int sizeOf(int x){return __builtin_popcount(x);}
int main(){
 long long tested=0, suffixes=0, sharp=0, configurations=0;
 for(int graph=1; graph<64; graph++){
  int inc[4]={}, e=0;
  for(int i=0;i<4;i++)for(int j=i+1;j<4;j++,e++)if(graph>>e&1){inc[i]|=1<<e;inc[j]|=1<<e;}
  int cover[16]={}; for(int y=1;y<16;y++) cover[y]=cover[y&(y-1)]|inc[__builtin_ctz(y)];
  int o[]={0,1,2,3};
  do{for(int h=0;h<=4;h++)for(int s=h;s<=4;s++)for(int k=1;k<=sizeOf(graph);k++)for(int d=1;d<=k;d++){
   bool allowed=true;
   for(int i=s;i<4;i++)if(min(k,sizeOf(inc[o[i]]))>d)allowed=false;
   if(!allowed)continue;
   ++configurations;
   int added[4],logical[4], scheduled=0;
   for(int i=0;i<4;i++){
    int rest=inc[o[i]]&~scheduled, limit=i<h?k:(i<s?6:d);
    added[i]=0;for(int a=0;a<limit&&rest;a++){int bit=rest&-rest; added[i]|=bit;rest^=bit;}
    logical[i]=added[i]|(inc[o[i]]&scheduled);scheduled|=added[i];
   }
   for(int y=0;y<16;y++){
    int aux=0,stop=0;
    while(stop<4&&sizeOf(aux)<k){if(y>>o[stop]&1)aux|=logical[stop];stop++;}
    assert((sizeOf(aux)>=k)==(sizeOf(cover[y])>=k));
    if(sizeOf(aux)<k)continue;
    tested++;
    for(int t=s;t<stop;t++){
     int suff=0, count=0;
     for(int i=t;i<4;i++){suff|=1<<o[i];if(i<stop&&(y>>o[i]&1))count+=sizeOf(added[i]);}
     int least=5;
     for(int z=y;z;z=(z-1)&y)if(sizeOf(cover[z])>=k) least=min(least,sizeOf(z&suff));
     assert(least>0 && count<=(2*d-1)*least);
     suffixes++; if(d>=2 && count==(2*d-1)*least)sharp++;
    }
   }
  }}while(next_permutation(o,o+4));
 }
 printf("configurations=%lld feasible_paths=%lld reached_suffixes=%lld tight_with_d_ge_2=%lld\n",configurations,tested,suffixes,sharp);
}
