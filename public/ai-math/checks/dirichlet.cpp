#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdlib>
#include <iostream>
#include <string>
using ll=long long; using I=__int128_t;
constexpr ll F=1000000000LL,T=1000000LL;
constexpr ll GAM=54*F/1000;
I ceildiv(I a,I b){assert(b>0);return a>=0?(a+b-1)/b:a/b;}
ll isqrt(I v){assert(v>=0);ll q=(ll)sqrtl((long double)v);while(I(q)*q>v)--q;while(I(q+1)*(q+1)<=v)++q;return q;}
std::string str(I a){if(!a)return "0";std::string s;while(a){s.push_back('0'+a%10);a/=10;}std::reverse(s.begin(),s.end());return s;}
// All certified quantities are integers. Floating point is only used to
// select a rational tangent point or a search order, never for a bound.
ll psi(ll g0,ll g1,ll un,ll d2,ll N2){
 if(g0<=0||!un)return 0;
 ll ud=un+d2;
 assert(g1<=0);
 ll b=(ll)(I(-g1)*d2/N2);
 if(!b)return (ll)ceildiv(I(g0)*un,ud);
 if(d2 && I(g0+b)*d2*d2>=I(b)*ud*ud)
  return std::max(0LL,(ll)ceildiv(I(g0)*un*d2-I(b)*un*un,I(ud)*d2));
 return g0+2*b-2*isqrt(I(b)*(g0+b));
}
ll bound(ll A,ll B,ll a,ll t,ll m2,ll d2,ll N2,ll i12){
 assert(t>=a&&a>0);
 ll c=t-a;
 ll C=std::max(0LL,(ll)ceildiv(I(F)*F*625681*i12,I(4000000)*N2*t)-GAM);
 ll un=N2-m2,ud=un+d2;
 // Select the tangent to the concave quadratic at an approximate
 // maximizer of x/(x+d) times the optimized quadratic.
 double m=(double)m2/N2,d=(double)d2/N2;
 double cc=(double)c,aa=(double)A-cc*m;
 double bb=(double)(B+C+c),gg=(double)(GAM+C);
 double vertex=std::clamp(bb/(2*gg),m,1.0);
 double lo=0,hi=1-m;
 if(d==0)hi=0;
 else for(int it=0;it<18;++it){
  double x=(lo+hi)*.5,l=std::max(vertex,m+x);
  double g=aa-cc*x+l*(bb-gg*l);
  double gp=-cc+std::min(0.0,bb-2*gg*l);
  double der=d*g+x*(x+d)*gp;
  if(der>0)lo=x;else hi=x;
 }
 double x=(lo+hi)*.5,l=std::max(vertex,m+x);
 ll l0=std::clamp((ll)llround(l*T),0LL,T);
 ll slope=(ll)ceildiv(I(B+C+c)*T-2*I(GAM+C)*l0,T);
 ll g0=A+(ll)ceildiv(I(GAM+C)*l0*l0,I(T)*T)
        +(ll)ceildiv(-I(c)*m2,N2);
 if(slope>=0)g0+=slope;
 else g0+=(ll)ceildiv(I(slope)*m2,N2);
 ll g1=-c+std::min(0LL,slope);
 return psi(g0,g1,un,d2,N2);
}
int main(int argc,char**argv){
 ll N=argc>1?atoll(argv[1]):2000;assert(0<N&&N<=20000);
 ll N2=N*N;I N4=I(N2)*N2,total=0;ll count=0,refined=0;
 for(ll i=0;i<2*N;++i){
  ll best=0,i2=i*i,i12=(i+1)*(i+1);
  I base=3238*N4-1180*I(i2)*N2;
  I an=895*I(N2)-45*I(i12);
  ll a=(ll)(I(F)*an/(1000*I(N2)));assert(a>0);
  // Visit cells near a heuristic maximizer first. Every cell is visited.
  double r=(i+.5)/N;
  ll center=std::clamp((ll)llround(N*(r<.4?.8*r:.62-.40*r*r)), -N,N-1);
  for(ll p=0;p<2*N;++p){
   ll j=center+p;
   if(j>=N)j=-N+(j-N);
   ++count;
   ll m=std::min(llabs(j),llabs(j+1)),m2=m*m;
   ll c=j*(j<0?i+1:i);
   ll A=(ll)ceildiv(I(F)*(base-105*I(c)*N2-an*m2),1000*N4);
   ll B=(ll)ceildiv(I(F)*(180*I(N2)-319*I(i2)-791*I(c)),1000*I(N2));
   ll d=std::max({0LL,i-j-1,j-i-1}),d2=d*d;
   ll un=N2-m2;
   if(!un)continue;
   // Cheap valid bound from t=a and the unrestricted quadratic maximum.
   ll C=std::max(0LL,(ll)ceildiv(I(F)*F*625681*i12,I(4000000)*N2*a)-GAM);
   ll Bc=B+C,G=GAM+C;
   ll qmax=A;
   if(Bc>0){
    if(Bc>=2*G)qmax+=Bc-G;
    else qmax+=(ll)ceildiv(I(Bc)*Bc,4*I(G));
   }
   if(qmax<=0 || ceildiv(I(qmax)*un,un+d2)<=best)continue;
   ll val=bound(A,B,a,a,m2,d2,N2,i12);
   if(val<=best)continue;
   ++refined;
   // Any positive t is valid; these choices merely improve the bound.
   // Try t above a to retain the cost of the momentum variance in u.
   for(ll off:{50LL,150LL,300LL,600LL,1000LL,2000LL,4000LL}){
    ll t=a+off*(F/1000);
    val=std::min(val,bound(A,B,a,t,m2,d2,N2,i12));
    if(val<=best)break;
   }
   best=std::max(best,val);
  }
  total+=I(best)*(2*i+1);
 }
 I denom=I(F)*N2;
 std::cout<<"N="<<N<<" rectangles="<<count<<" refined="<<refined<<"\nJ_upper="<<str(total)<<"/"<<str(denom)<<"\n";
 std::cout.precision(17);std::cout<<"coefficient_lower="<<1.865L*(long double)denom/(long double)total<<"\n";
 const bool certified = I(373)*denom*100000 > I(200)*71899*total;
 std::cout<<"coefficient>0.71899: "<<(certified?"YES":"NO")<<"\n";
 if(N==8000){
  assert(total==I(166008527980489870LL));
  assert(count==256000000LL && certified);
 }
}
