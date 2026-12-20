#include<cassert>
#include<cstdio>
#include<algorithm>
using namespace std;
using L=long long;
int main(){
 L g[800],a[800],c[31419];
 for(int i=0;i<800;i++)assert(scanf("%lld%lld",g+i,a+i)==2);
 for(L& x:c)assert(scanf("%lld",&x)==1);
 L worst[4]={};
 for(int j=58;j<=880;j++){
  int s=j<=200?0:j<=480?1:j<=720?2:3;
  for(int k=0;80*k<=3*j+2;k++){
   L sum=0;
   for(int i=0;i<800;i++){
    L z=(j*g[i]-40*k*a[i])/20%62831853072LL;
    if(z<0)z=-z;
    z=min(z,62831853072LL-z);
    sum+=c[z/1000000];
   }
   worst[s]=max(worst[s],sum);
  }
 }
 assert(worst[0]<5775000000LL && worst[1]<4075000000LL && worst[2]<2540000000LL && worst[3]<2200000000LL);
 for(L s:worst)printf("%lld/5000000000\n",8000000000LL-s);
}
