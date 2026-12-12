(* (c) 2026 Guy Francis Mongelli | Mongelli Labs | All rights reserved.
   Optional native Wolfram Language tests. Run in a fresh Wolfram kernel.
   This script does not install or activate a kernel. *)
Get["equations/MongelliDE.wl"];
If[StringContainsQ[$Version,"Mathics"],Print["SKIP: requires Wolfram kernel"];Exit[2]];
failures={};
check[id_,truth_]:=If[TrueQ[truth],Print["PASS ",id],AppendTo[failures,id];Print["FAIL ",id]];
chart=MLChart[{"ProlateSpheroidal",3},{u,v,w}];
check["coordinate-database",ListQ[chart]&&Dimensions[chart[[2]]]=={3,3}];
answer=MLNative["Symbolic",{y'[t]+2*y[t]==0,y[0]==3},y[t],{t},30];
check["symbolic-ivp",answer=!=$Failed&&TrueQ[Simplify[answer==3 Exp[-2*t]]]];
num=MLNative["Numeric",{a'[t]==-a[t]*b[t],b'[t]==a[t]*b[t],a[0]==1,b[0]==1},
 {a,b},{{t,0,1}},60];
check["nonlinear-ivp",ListQ[num]&&Length[num]==2&&Max[Table[Abs[num[[1]][s]+num[[2]][s]-2],{s,0,1,1/10}]]<10^-6];
heat=MLNative["Numeric",{D[z[t,x],t]==D[z[t,x],{x,2}],z[0,x]==Sin[Pi*x],z[t,0]==0,z[t,1]==0},
 z,{{t,0,1/10},{x,0,1}},90];
check["parabolic-pde",Head[heat]===InterpolatingFunction&&Abs[heat[1/20,1/2]-Exp[-Pi^2/20]]<0.001];
Print["Native failures ",Length[failures]];
If[failures=!={},Exit[1]];
