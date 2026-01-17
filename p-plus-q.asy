include "pre-ec";

/// This is where things get hand configured.
// y^{2}=x^{3}+ax+b

// curve parameters
int a = -2;
int b = 2;

// Set points P and Q
real Px =-0.90; bool PyPositive = false;
real Qx = 1.2; bool QyPositive = false;

include "post-config";

pair R = addPoints(P, Q);

dot(P); label("$P=(x_1,y_1)$", P, 2*SSE);
dot(Q); label("$Q=(x_2,y_2)$", Q, 2.5*E + 0.6*S);
dot(R); label("$P+Q=(x_3,y_3)$", R, NE);

draw(graph(lineFrom(P,Q), -2, 2.8));
dot(inv(R)); draw((R -- inv(R)), dashed);

shipout(format="svg", bbox(Fill(white)));
