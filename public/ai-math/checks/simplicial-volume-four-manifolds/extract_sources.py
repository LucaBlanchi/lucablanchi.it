"""Extract the three C++17 enumeration programs into a new directory."""
from pathlib import Path

SOURCES = {
    'check_rank_three.cpp': r"""// g++ -O3 -std=c++17 check_rank_three.cpp -o check_rank_three
// ./check_rank_three   (all branches) or ./check_rank_three 5 (one branch).
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
using namespace std;
using Row=uint64_t;
Row face[30][3], pivot[36], front[6], backval[6];
int orientation[6]={1};
long long leaves=0;
int first_partner;

// Canonical normal form modulo the current (triangular) equations.
Row reduce_row(Row x) {
    Row free_part=0;
    while(x) {
        int i=__builtin_ctzll(x);
        if(pivot[i]) x^=pivot[i];
        else {free_part|=Row(1)<<i; x&=x-1;}
    }
    return free_part;
}
// The constant cochain pairs to zero. Test the five differences.
bool possible(const Row *v) {
    Row basis[2];
    int rank=0;
    for(int i=1;i<6;i++) {
        Row x=reduce_row(v[0]^v[i]);
        for(int j=0;j<rank;j++) x=min(x,x^basis[j]);
        if(x) {
            if(rank==2) return true;
            basis[rank++]=x;
        }
    }
    return false;
}
int cup_rank() {
    Row matrix[36]={}, basis[36]={};
    for(int i=0;i<6;i++) {
        Row x=reduce_row(front[i]), y=reduce_row(backval[i]);
        while(x) {matrix[__builtin_ctzll(x)]^=y; x&=x-1;}
    }
    int rank=0;
    for(Row x:matrix) while(x) {
        int i=__builtin_ctzll(x);
        if(basis[i]) x^=basis[i];
        else {basis[i]=x; rank++; break;}
    }
    return rank;
}
void scan(unsigned mask,int known,int positive,int dimension,int depth) {
    if(!mask) {
        leaves++;
        if(cup_rank()>=3) {cerr<<"Rank at least three found\n"; exit(1);}
        return;
    }
    int i=__builtin_ctz(mask);
    if(i/5>=known) return; // A closed component was completed too soon.
    mask^=1u<<i;
    int sign=orientation[i/5]*((i%5)%2?-1:1);
    for(unsigned w=mask;w;w&=w-1) {
        int j=__builtin_ctz(w), m=j/5;
        if(m>known) break; // Name a new simplex only when first met.
        if(depth==0 && j!=first_partner) continue;
        int other=-sign*((j%5)%2?-1:1);
        if(m<known && orientation[m]!=other) continue;
        if(m==known) {
            if((other==1?positive:known-positive)==3) continue;
            orientation[m]=other;
        }
        int added[3], count=0;
        for(int h=0;h<3;h++) {
            Row x=face[i][h]^face[j][h];
            while(x) {
                int k=__builtin_ctzll(x);
                if(!pivot[k]) {pivot[k]=x; added[count++]=k; break;}
                x^=pivot[k];
            }
        }
        if(dimension-count>=4 && (depth<6 || (possible(front)&&possible(backval))))
            scan(mask^(1u<<j),known+(m==known),positive+(m==known&&other>0),
                 dimension-count,depth+1);
        while(count) pivot[added[--count]]=0;
    }
}
int main(int argc,char**argv) {
    for(int i=0;i<6;i++) {
        Row a=Row(1)<<(6*i),b=a*2,c=a*4,d=a*8,e=a*16,f=a*32;
        Row v[5][3]={{a^b^d,a^c^e,b^c^f},{d,e,f},{b,c,f},{a,c,e},{a,b,d}};
        front[i]=a; backval[i]=d^e^f;
        for(int j=0;j<5;j++) copy(v[j],v[j]+3,face[5*i+j]);
    }
    int expected[10]={0,332,0,89,0,518,125,533,454,2119};
    bool done=false;
    for(int j:{1,3,5,6,7,8,9}) {
        if(argc>1 && atoi(argv[1])!=j) continue;
        done=true; first_partner=j; leaves=0;
        scan((1u<<30)-1,1,1,36,0);
        cout<<j<<" "<<leaves<<endl;
        if(leaves!=expected[j]) return 2;
    }
    return done?0:3;
}
""",
    'rational.cpp': r"""#include <algorithm>
#include <array>
#include <climits>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <stdexcept>
#include <vector>
#include <cstdlib>

using i128=__int128_t;
long long check(i128 x){if(x>LLONG_MAX||x<LLONG_MIN)throw std::runtime_error("overflow");return (long long)x;}
struct R{long long a,b;R(long long x=0,long long y=1):a(x),b(y){if(!b)throw std::runtime_error("zero denom");if(b<0){a=-a;b=-b;}auto g=std::gcd(a,b);a/=g;b/=g;} R operator-()const{return R(-a,b);}friend R operator+(R x,R y){return R(check((i128)x.a*y.b+(i128)y.a*x.b),check((i128)x.b*y.b));}friend R operator-(R x,R y){return x+(-y);}friend R operator*(R x,R y){return R(check((i128)x.a*y.a),check((i128)x.b*y.b));}friend R operator/(R x,R y){return R(check((i128)x.a*y.b),check((i128)x.b*y.a));} R&operator+=(R y){return *this=*this+y;}R&operator-=(R y){return *this=*this-y;}R&operator/=(R y){return *this=*this/y;}friend bool operator==(R x,R y){return x.a==y.a&&x.b==y.b;}friend bool operator!=(R x,R y){return !(x==y);}friend std::ostream& operator<<(std::ostream&o,R x){return o<<x.a<<"/"<<x.b;}};
using namespace std;
int p,c[3],w[15],F[15][4],fr[3],ba[3];vector<int> G[15],part;long long cnt;int roots[30];bool found;
int findr(int x){while(roots[x]!=x)x=roots[x]=roots[roots[x]];return x;}
int mod(int x){x%=p;return x<0?x+p:x;}
int inv(int x){for(int y=1;y<p;y++)if(mod(x*y)==1)return y;abort();}
bool test(){
 cnt++;iota(roots,roots+30,0);for(int g:part){int i=__builtin_ctz(g);for(int b=g&(g-1);b;b&=b-1){int j=__builtin_ctz(b);for(int z=0;z<4;z++)roots[findr(F[i][z])]=findr(F[j][z]);}}
 int ix[30],lab[30];fill(lab,lab+30,-1);int m=0;for(int i=0;i<30;i++){int x=findr(i);if(lab[x]==-1)lab[x]=m++;ix[i]=lab[x];}if(m<2)return false;
 R D[15][30];int n=part.size();for(int i=0;i<n;i++){int t=__builtin_ctz(part[i]);for(int j=0;j<4;j++)D[i][ix[F[t][j]]]+=j%2?-1:1;}
 int piv[15],r=0;bool used[30]={};for(int j=0;j<m&&r<n;j++){int k=r;while(k<n&&D[k][j]==0)k++;if(k==n)continue;for(int l=0;l<m;l++)swap(D[r][l],D[k][l]);R q=D[r][j];for(int l=j;l<m;l++)D[r][l]/=q;for(int k=0;k<n;k++)if(k!=r&&D[k][j]!=0){R z=D[k][j];for(int l=j;l<m;l++)D[k][l]-=z*D[r][l];}piv[r++]=j;used[j]=true;}
 if(m-r<2)return false;vector<vector<R>> N;for(int j=0;j<m;j++)if(!used[j]){vector<R>x(m);x[j]=1;for(int i=0;i<r;i++)x[piv[i]]=-D[i][j];N.push_back(x);}
 for(int i=0;i<(int)N.size();i++)for(int j=i;j<(int)N.size();j++){
  vector<R>x=N[i];if(i!=j)for(int k=0;k<m;k++)x[k]+=N[j][k];R z=0;for(int k=0;k<3;k++)z+=R(c[k])*x[ix[fr[k]]]*x[ix[ba[k]]];
  if(z!=0){cout<<"FOUND rational c="<<c[0]<<","<<c[1]<<","<<c[2]<<" cup="<<z<<"\n";return true;}
 }return false;
}
void rec(int mask){if(found)return;if(!mask){found=test();return;}int i=__builtin_ctz(mask);for(int g:G[i])if((g&mask)==g){part.push_back(g);rec(mask^g);part.pop_back();if(found)return;}}
void run(int prime,int a,int b,int cc,bool integral){p=prime;c[0]=a;c[1]=b;c[2]=cc;for(int s=0;s<3;s++)for(int i=0;i<5;i++)w[5*s+i]=c[s]*(i%2?-1:1);for(auto&v:G)v.clear();int L=1<<15;vector<int>sum(L),zero(L);for(int g=1;g<L;g++){int i=__builtin_ctz(g);sum[g]=sum[g&(g-1)]+w[i];zero[g]=integral?!sum[g]:!mod(sum[g]);}
 // minimal zero sets: compute whether any proper subset zero using monotone DP.
 vector<char>has(L);for(int g=1;g<L;g++){bool z=false;for(int b=g;b;b&=b-1)if(has[g^(b&-b)]){z=true;break;}has[g]=z||zero[g];if(z||!zero[g])continue;for(int b=g;b;b&=b-1)G[__builtin_ctz(b)].push_back(g);}
 cnt=0;found=false;rec(L-1);cout<<"checked p="<<p<<" c="<<a<<","<<b<<","<<cc<<" integral="<<integral<<" partitions="<<cnt<<" found="<<found<<"\n"<<flush;
}
int main(){map<array<int,3>,int> ts;int t=0;for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)for(int k=j+1;k<5;k++)ts[{i,j,k}]=t++;for(int s=0;s<3;s++){fr[s]=10*s+ts[{0,1,2}];ba[s]=10*s+ts[{2,3,4}];for(int i=0;i<5;i++){int j0=0;for(int j=0;j<5;j++)if(j!=i){array<int,3>a;int z=0;for(int k=0;k<5;k++)if(k!=i&&k!=j)a[z++]=k;F[5*s+i][j0++]=10*s+ts[a];}}}
 for(auto ab:vector<pair<int,int>>{{1,1},{1,2},{1,3},{1,4},{2,3}})run(101,ab.first,ab.second,-ab.first-ab.second,true);
}

""",
    'primes.cpp': r"""#include <algorithm>
#include <array>
#include <climits>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <stdexcept>
#include <vector>
#include <cstdlib>

using namespace std;
int p,c[3],w[15],F[15][4],fr[3],ba[3];vector<int> G[15],part;long long cnt;int roots[30];bool found;
int findr(int x){while(roots[x]!=x)x=roots[x]=roots[roots[x]];return x;}
int mod(int x){x%=p;return x<0?x+p:x;}
int inv(int x){for(int y=1;y<p;y++)if(mod(x*y)==1)return y;abort();}
bool test(){
 cnt++;iota(roots,roots+30,0);for(int g:part){int i=__builtin_ctz(g);for(int b=g&(g-1);b;b&=b-1){int j=__builtin_ctz(b);for(int z=0;z<4;z++)roots[findr(F[i][z])]=findr(F[j][z]);}}
 int ix[30],lab[30];fill(lab,lab+30,-1);int m=0;for(int i=0;i<30;i++){int x=findr(i);if(lab[x]==-1)lab[x]=m++;ix[i]=lab[x];}if(m<2)return false;
 int D[15][30]={};int n=part.size();for(int i=0;i<n;i++){int t=__builtin_ctz(part[i]);for(int j=0;j<4;j++)D[i][ix[F[t][j]]]+=j%2?-1:1;for(int j=0;j<m;j++)D[i][j]=mod(D[i][j]);}
 int piv[15],r=0;bool used[30]={};for(int j=0;j<m&&r<n;j++){int k=r;while(k<n&&!D[k][j])k++;if(k==n)continue;for(int l=0;l<m;l++)swap(D[r][l],D[k][l]);int q=inv(D[r][j]);for(int l=j;l<m;l++)D[r][l]=mod(q*D[r][l]);for(int k=0;k<n;k++)if(k!=r&&D[k][j]){int z=D[k][j];for(int l=j;l<m;l++)D[k][l]=mod(D[k][l]-z*D[r][l]);}piv[r++]=j;used[j]=true;}
 if(m-r<2)return false;vector<vector<int>> N;for(int j=0;j<m;j++)if(!used[j]){vector<int>x(m);x[j]=1;for(int i=0;i<r;i++)x[piv[i]]=mod(-D[i][j]);N.push_back(x);}
 for(int i=0;i<(int)N.size();i++)for(int j=i;j<(int)N.size();j++){
  vector<int>x=N[i];if(i!=j)for(int k=0;k<m;k++)x[k]=mod(x[k]+N[j][k]);int z=0;for(int k=0;k<3;k++)z+=c[k]*x[ix[fr[k]]]*x[ix[ba[k]]];
  if(mod(z)){cout<<"FOUND p="<<p<<" c="<<c[0]<<","<<c[1]<<","<<c[2]<<" groups=";for(int g:part){cout<<"[";for(int b=g;b;b&=b-1){int i=__builtin_ctz(b);cout<<i/5<<":"<<i%5<<",";}cout<<"]";}cout<<" values=";for(int i=0;i<30;i++)cout<<x[ix[i]]<<",";cout<<" cup="<<mod(z)<<"\n";return true;}
 }return false;
}
void rec(int mask){if(found)return;if(!mask){found=test();return;}int i=__builtin_ctz(mask);for(int g:G[i])if((g&mask)==g){part.push_back(g);rec(mask^g);part.pop_back();if(found)return;}}
void run(int prime,int a,int b,int cc,bool integral){p=prime;c[0]=a;c[1]=b;c[2]=cc;for(int s=0;s<3;s++)for(int i=0;i<5;i++)w[5*s+i]=c[s]*(i%2?-1:1);for(auto&v:G)v.clear();int L=1<<15;vector<int>sum(L),zero(L);for(int g=1;g<L;g++){int i=__builtin_ctz(g);sum[g]=sum[g&(g-1)]+w[i];zero[g]=integral?!sum[g]:!mod(sum[g]);}
 // minimal zero sets: compute whether any proper subset zero using monotone DP.
 vector<char>has(L);for(int g=1;g<L;g++){bool z=false;for(int b=g;b;b&=b-1)if(has[g^(b&-b)]){z=true;break;}has[g]=z||zero[g];if(z||!zero[g])continue;for(int b=g;b;b&=b-1)G[__builtin_ctz(b)].push_back(g);}
 cnt=0;found=false;rec(L-1);cout<<"checked p="<<p<<" c="<<a<<","<<b<<","<<cc<<" integral="<<integral<<" partitions="<<cnt<<" found="<<found<<"\n"<<flush;
}
int main(){map<array<int,3>,int> ts;int t=0;for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)for(int k=j+1;k<5;k++)ts[{i,j,k}]=t++;for(int s=0;s<3;s++){fr[s]=10*s+ts[{0,1,2}];ba[s]=10*s+ts[{2,3,4}];for(int i=0;i<5;i++){int j0=0;for(int j=0;j<5;j++)if(j!=i){array<int,3>a;int z=0;for(int k=0;k<5;k++)if(k!=i&&k!=j)a[z++]=k;F[5*s+i][j0++]=10*s+ts[a];}}}
 for(int prime:{3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97,101,103,107,109,113}){p=prime;set<array<int,3>> done;for(int u=1;u<p-1;u++){array<int,3>a={1,u,p-1-u},best={p,p,p};for(int k=1;k<p;k++){array<int,3>t={mod(k*a[0]),mod(k*a[1]),mod(k*a[2])};sort(t.begin(),t.end());best=min(best,t);}if(done.insert(best).second)run(prime,best[0],best[1],best[2],false);}}

}

""",
}


if __name__ == "__main__":
    target = Path("enumerations")
    target.mkdir()
    for name, source in SOURCES.items():
        (target / name).write_text(source, encoding="utf-8")
