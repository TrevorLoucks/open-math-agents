// Dependency-free exact structure checks. No rational-point enumeration or rank computation.
// Usage: bun symmetric-cubic-genus-two-checks.ts > symmetric-cubic-genus-two-checks.json
type Poly = bigint[];
function check(ok: boolean, message: string): asserts ok {
  if (!ok) throw new Error(message);
}
function trim(a: Poly): Poly {
  const b = a.slice();
  while (b.length > 1 && b.at(-1) === 0n) b.pop();
  return b;
}
function addPoly(a: Poly, b: Poly): Poly {
  return trim(Array.from({length: Math.max(a.length,b.length)}, (_,i) => (a[i]??0n)+(b[i]??0n)));
}
function scalePoly(a: Poly, c: bigint): Poly { return trim(a.map(x => x*c)); }
function mulPoly(a: Poly, b: Poly): Poly {
  const c = Array<bigint>(a.length+b.length-1).fill(0n);
  a.forEach((x,i) => b.forEach((y,j) => {c[i+j] += x*y;}));
  return trim(c);
}
function cube(a: Poly): Poly { return mulPoly(mulPoly(a,a),a); }
function zero(a: Poly): boolean { return a.every(x => x===0n); }

const F: Poly = [16n,0n,-27n,0n,54n,0n,-27n];
const firstX: Poly = [2n,0n,-3n];
check(zero(addPoly(addPoly(addPoly(cube(firstX),scalePoly(firstX,-3n)),[14n]),scalePoly(F,-1n))),
      'First elliptic quotient identity failed');
// Clear u^6 from the second quotient identity before comparing coefficients.
const secondNumerator: Poly = [16n,0n,-9n];
const secondIdentity = addPoly(addPoly(addPoly(cube(secondNumerator),
  scalePoly(mulPoly(secondNumerator,[0n,0n,0n,0n,1n]),621n)),
  [0n,0n,0n,0n,0n,0n,-594n]),scalePoly(F,-256n));
check(zero(secondIdentity),'Second elliptic quotient identity failed');
const modelX: Poly = [-1n,4n];
check(zero(addPoly(addPoly(addPoly(cube(modelX),scalePoly(modelX,621n)),[-594n]),
  scalePoly([-76n,156n,-3n,4n],-16n))), 'Minimal-to-short model identity failed');

// Exact fraction-free Bareiss determinant, with row swaps and divisibility checks.
function determinant(matrix: bigint[][]): bigint {
  const a = matrix.map(row => row.slice()), n = a.length;
  if (n===0) return 1n;
  check(a.every(row => row.length===n),'Nonsquare determinant input');
  let sign=1n, previous=1n;
  for (let k=0; k<n-1; k++) {
    let pivotRow=k;
    while (pivotRow<n && a[pivotRow][k]===0n) pivotRow++;
    if (pivotRow===n) return 0n;
    if (pivotRow!==k) { [a[k],a[pivotRow]]=[a[pivotRow],a[k]]; sign=-sign; }
    const pivot=a[k][k];
    for (let i=k+1;i<n;i++) {
      for (let j=k+1;j<n;j++) {
        const numerator=a[i][j]*pivot-a[i][k]*a[k][j];
        check(numerator%previous===0n,'Nonexact Bareiss division');
        a[i][j]=numerator/previous;
      }
      a[i][k]=0n;
    }
    previous=pivot;
  }
  return sign*a[n-1][n-1];
}
function resultant(f: Poly, g: Poly): bigint {
  const ff=trim(f),gg=trim(g),m=ff.length-1,n=gg.length-1;
  const a=Array.from({length:m+n},()=>Array<bigint>(m+n).fill(0n));
  const fd=ff.slice().reverse(),gd=gg.slice().reverse();
  for(let i=0;i<n;i++) fd.forEach((v,j)=>{a[i][i+j]=v;});
  for(let i=0;i<m;i++) gd.forEach((v,j)=>{a[n+i][i+j]=v;});
  return determinant(a);
}
const derivative=F.slice(1).map((v,i)=>v*BigInt(i+1));
const degree=F.length-1;
const leadingCoefficient=F[degree];
const signedResultant=((degree*(degree-1)/2)%2===0?1n:-1n)*resultant(F,derivative);
check(signedResultant%leadingCoefficient===0n,'Nonintegral discriminant');
const D=signedResultant/leadingCoefficient;
check(D===2n**22n*3n**23n,'Unexpected sextic discriminant');

function gcd(a: bigint,b: bigint): bigint {
  while(b!==0n) [a,b]=[b,a%b];
  return a<0n?-a:a;
}
class Rational {
  readonly n: bigint; readonly d: bigint;
  constructor(n: bigint,d=1n) {
    check(d!==0n,'Zero rational denominator');
    const g=gcd(n,d),sign=d<0n?-1n:1n;
    this.n=sign*n/g; this.d=sign*d/g;
  }
  add(b: Rational): Rational { return new Rational(this.n*b.d+b.n*this.d,this.d*b.d); }
  sub(b: Rational): Rational { return this.add(b.neg()); }
  mul(b: Rational): Rational { return new Rational(this.n*b.n,this.d*b.d); }
  div(b: Rational): Rational { return new Rational(this.n*b.d,this.d*b.n); }
  neg(): Rational { return new Rational(-this.n,this.d); }
  eq(b: Rational): boolean { return this.n===b.n&&this.d===b.d; }
}
const q=(n: bigint,d=1n)=>new Rational(n,d);
type Point=[Rational,Rational]|null;
function pointEquals(P:Point,R:Point):boolean {
  return P===null?R===null:R!==null&&P[0].eq(R[0])&&P[1].eq(R[1]);
}
function addPoint(P:Point,R:Point,A:bigint):Point {
  if(P===null)return R;
  if(R===null)return P;
  const [x,y]=P,[X,Y]=R;
  if(x.eq(X)&&y.eq(Y.neg()))return null;
  const m=pointEquals(P,R)?q(3n).mul(x).mul(x).add(q(A)).div(q(2n).mul(y)):Y.sub(y).div(X.sub(x));
  const z=m.mul(m).sub(x).sub(X);
  return [z,m.mul(x.sub(z)).sub(y)];
}
const P:Point=[q(2n),q(4n)],Q:Point=[q(7n),q(64n)],G1:Point=[q(-1n),q(4n)],G2:Point=[q(39n),q(288n)];
check(pointEquals(addPoint(P,P,-3n),[q(-175n,64n),q(679n,512n)]),'E1 doubling failed');
check(pointEquals(addPoint(Q,Q,621n),[q(22n),q(-154n)]),'E2 doubling failed');
check(pointEquals(addPoint(addPoint(Q,Q,621n),Q,621n),[q(40999n,225n),q(8378432n,3375n)]),'E2 tripling failed');
check(pointEquals(addPoint(G1,G1,-3n),[q(2n),q(-4n)]),'E1 generator relation failed');
check(pointEquals(addPoint(addPoint(G2,G2,621n),G2,621n),[q(7n),q(-64n)]),'E2 generator relation failed');

function mod(a:bigint,p:bigint):bigint {const r=a%p;return r<0n?r+p:r;}
function powMod(a:bigint,n:bigint,p:bigint):bigint {
  let r=1n,b=mod(a,p);
  for(let e=n;e>0n;e>>=1n){if(e&1n)r=r*b%p;b=b*b%p;}
  return r;
}
const traces=[];
for(const p of [5n,13n,17n]) {
  const row:bigint[]=[];
  for(const [A,B] of [[-3n,14n],[621n,-594n]]) {
    let count=1n;
    for(let z=0n;z<p;z++) {
      const w=mod(z*z*z+A*z+B,p);
      count+=w===0n?1n:(powMod(w,(p-1n)/2n,p)===1n?2n:0n);
    }
    row.push(p+1n-count);
  }
  check(row.every(a=>a%p!==0n),'Supersingular prime unexpectedly selected');
  traces.push({p:Number(p),traces:row.map(Number),both_ordinary:true});
}
console.log(JSON.stringify({status:'exact checks passed',polynomial_map_identities:3,
  elliptic_group_identities:5,sextic_discriminant:D.toString(),
  discriminant_factorization:{'2':22,'3':23},good_ordinary_checks:traces,
  scope:'No rational-point classification or Mordell-Weil rank computation is performed by this checker.'},null,2));
