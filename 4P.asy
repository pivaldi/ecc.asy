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

pair p2 = addPoints(P,P);
pair p3 = addPoints(P, p2);
pair p4 = addPoints(p2, p2);

dot(P); label("$P$", P, SSE);
dot(p2); label("$2P$", p2, W);
dot(p3); label("$3P$", p3, 2S);
dot(p4); label("$4P$", p4, NE);

draw(graph(lineFrom(P,p2), -1.6, 2.4));
label("$(D_1)$", p2+(0.6,0.55), S);
label("$(D_2)$", p2+(0.6,-3.1), N);

pair ip2 = inv(p2);
dot(ip2); label("$-2P$", ip2, SW);
draw((p2 -- ip2), dashed);
draw(graph(lineFrom(P,ip2), -2.2, 3));
label("$(T_P)$", P+(-0.95,0.15), N);

pair ip3 = inv(p3);
dot(ip3); label("$-3P$", ip3, SE);
draw((p3 -- ip3), dashed);

draw(graph(lineFrom(P, p3), -2, 2.5));
pair ip4 = inv(p4);
dot(ip4); label("$-4P$", ip4, SE);
draw((p4 -- ip4), dashed);

shipout("4p", format="svg", bbox(Fill(white)));
