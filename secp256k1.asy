import graph;
size(350, 350, keepAspect=true);

int p = 2503; // prime, and p % 4 == 3 (like secp256k1)
real scale = 1.0; // change to enlarge/shrink points

// Positive modulo
// Asymptote’s % can return negative values when a < 0.
// In modular arithmetic we want positive modulo.
int mod(int a, int m) {
  int r = a % m;
  return (r < 0) ? r + m : r;
}

// Recursive binary modular exponentiation
// See https://cp-algorithms.com/algebra/binary-exp.html
int modPow(int base, int e, int m) {
  if(e == 0) return 1 % m;

  int b = mod(base, m);

  if(e % 2 == 0) {
    int t = modPow(b, (int)(e/2), m);
    return mod(t*t, m);
  }

  return mod(b * modPow(b, e-1, m), m);
}

for(int x = 0; x < p; ++x) {
  // rhs = x^3 + 7 (mod p)
  int rhs = mod(mod(mod(x*x, p)*x, p) + 7, p);

  // candidate square root when p % 4 == 3
  // For primes p with p≡3(mod 4), if y^2 ≡ n (mod p) has a solution, then y ≡ n^((p+1)/4) (mod p)
  // https://en.wikipedia.org/wiki/Tonelli%E2%80%93Shanks_algorithm
  int y = modPow(rhs, (int)((p+1)/4), p);

  if(mod(y*y, p) == rhs) {
    dot(scale*(x, y));
    if(y != 0) {
      dot(scale*(x, p-y)); // the second root
    }
  }
}

xlimits(0, scale * p);
ylimits( 0, scale * p);
xaxis("$x$", Ticks());
yaxis("$y$", Ticks());

shipout(format="svg", bbox(Fill(white)));
