#include <cstdio>
#include <cassert>
#include <algorithm>
#include <cstdlib>
using namespace std;
using L=long long;
constexpr L R=100000000, S=1<<22;
struct Level{int m; L a,b,sub; int re[3000],im[3000];};
int main(int argc,char** argv){
 int d=atoi(argv[1]),last=atoi(argv[2]);
 Level *Z=new Level[last*d+5]();
 for(int i=2*d;i<=last*d+2;++i){
  auto& v=Z[i];
  assert(scanf("%d%lld",&v.m,&v.a)==2&&v.m<490);
  v.b=0;
  for(int j=0;j<=v.m;j++){
   int u,w;
   assert(scanf("%d%d",&u,&w)==2 && abs(u)<=2*S && abs(w)<=S);
   v.re[1500-j]=v.re[1500+j]=u;
   v.im[1500-j]=v.im[1500+j]=w;
   v.b-=(1+(j>0))*L(u);
  }
  v.sub=R*i*i/(4*d*d)-v.a;
 }
 auto err=[&](int i,bool outer){
  L span=Z[i+2].a-Z[i+1].a-Z[i].a+Z[i-1].a+R/(5*d)+100;
  L diff=Z[i+1].a-Z[i].a+50;
  assert(span>=0&&diff>0);
  // .19*2pi/4 < .30, .19*pi^2/2*.4 < .38
  return (55*span)/100+38*diff/(100*d)+R/(16*d*d)+20;
 };
 L low=R*100;int fails=0;
 for(int i=4*d;i<last*d;++i){
  for(int j=max(2*d+1,i*65/100-1);j<i;++j){
   if(100*(j+1)<65*i||100*(i+1-j)<145*d)continue;
   L best=1000000*R;
   int K=2*(i+1-j)/d;
   for(int a:{i,i+1})for(int b:{j,j+1}){
    auto &X=Z[a], &Y=Z[b];
    L worst=0;
    for(int k=0;k<=K;k++){
     L z=0;
     for(int l=1500-Y.m;l<=1500+Y.m;l++)z+=L(X.re[l+k])*Y.re[l]+L(X.im[l+k])*Y.im[l];
     worst=max(worst,z);
    }
    L f=((X.b+Y.b)*S-worst)/(S*S/R+1);
    best=min(best,X.sub-Y.sub+19*f/100);
   }
   L margin=best-err(i,true)-err(j,false)-R/500-R*(i+1)/(500*d);
   low=min(low,margin);
   if(margin<=0){if(fails<10)printf("fail %d %d %lld\n",i,j,margin);fails++;}
  }
 }
 printf("fails %d min %lld\n",fails,low);assert(fails==0);
}
