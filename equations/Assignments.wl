(* Copyright (c) 2026 Guy Francis Mongelli. Mongelli Labs. All rights reserved.
   Run in a fresh session from the root. See Assignments.md for methods and citations. *)
Get["equations/MongelliDE.wl"];
failures={};
(* DE-01 | Integrating factor | [6] *)
answer=MLIntegratingFactor[2*t,2*t*Exp[-t^2],{t,0},3,s];
If[TrueQ[Simplify[answer-(3+t^2)*Exp[-t^2]]==0],Print["PASS DE-01"],AppendTo[failures,1];Print["FAIL DE-01"]];

(* DE-02 | Harmonic forcing | [6] *)
answer=First[MLForced[{{-1}},{0},{Cos[s]},s,t]];
If[TrueQ[Simplify[D[answer,t]+answer-Cos[t]]==0&&(answer/.t->0)==0],Print["PASS DE-02"],AppendTo[failures,2];Print["FAIL DE-02"]];

(* DE-03 | Coupled concentration and accumulation | [6] *)
answer=MLLinear[{{-1,0,0},{1,-2,0},{0,-1,0}},{1,1,1},t];
If[TrueQ[Simplify[D[answer,t]-{-answer[[1]],answer[[1]]-2*answer[[2]],-answer[[2]]}]=={0,0,0}&&(answer/.t->0)=={1,1,1}],Print["PASS DE-03"],AppendTo[failures,3];Print["FAIL DE-03"]];

(* DE-04 | Variable coefficients | [6] *)
answer=MLTaylorODE[{1,-2*x,1},0,{x,0},{1,1},10];
If[TrueQ[And@@Table[Coefficient[Expand[D[answer,{x,2}]-2*x*D[answer,x]+answer],x,j]==0,{j,0,8}]],Print["PASS DE-04"],AppendTo[failures,4];Print["FAIL DE-04"]];

(* DE-05 | Competing kinetic orders | [6] *)
answer=1/MLIntegratingFactor[-6/5,11/10,{t,0},2,s];
If[TrueQ[Simplify[D[answer,t]+6*answer/5+11*answer^2/10]==0&&(answer/.t->0)==1/2],Print["PASS DE-05"],AppendTo[failures,5];Print["FAIL DE-05"]];

(* DE-06 | Fraction approaching equilibrium | [6] *)
answer=1-1/MLIntegratingFactor[0,2,{t,0},1,s];
If[TrueQ[Simplify[D[answer,t]-2*(1-answer)^2]==0&&(answer/.t->0)==0],Print["PASS DE-06"],AppendTo[failures,6];Print["FAIL DE-06"]];

(* DE-07 | First-order decay | [6] *)
answer=First[MLLinear[{{-3}},{2},t]];
If[TrueQ[Simplify[D[answer,t]+3*answer]==0&&(answer/.t->0)==2],Print["PASS DE-07"],AppendTo[failures,7];Print["FAIL DE-07"]];

(* DE-08 | Heat conduction with a prescribed initial field | [3,4] *)
answer=MLSeries["Heat",{{{{"DD",1,Pi}},1},{{{"DD",3,Pi}},1/3}},{x},t,1];
If[TrueQ[Simplify[D[answer,t]-D[answer,{x,2}]]==0&&(answer/.x->0)==0&&(answer/.x->Pi)==0],Print["PASS DE-08"],AppendTo[failures,8];Print["FAIL DE-08"]];

(* DE-09 | Spherical diffusion | [1,8] *)
answer=MLRadialHeat[r,t,3,0,Pi,1];
If[TrueQ[Simplify[D[answer,t]-MLRadial[answer,r,3,0]]==0&&Simplify[answer/.r->1]==0],Print["PASS DE-09"],AppendTo[failures,9];Print["FAIL DE-09"]];

(* DE-10 | Second order to first order | [6] *)
answer=MLLinear[First[MLCompanion[{4,0,1},0]],{1,0},t];
If[TrueQ[Simplify[D[answer,t]-{answer[[2]],-4*answer[[1]]}]=={0,0}],Print["PASS DE-10"],AppendTo[failures,10];Print["FAIL DE-10"]];

(* DE-11 | An initial value away from a singular point | [6] *)
answer=(2+Integrate[Exp[s],{s,1,t}])/t;
If[TrueQ[Simplify[t*D[answer,t]+answer-Exp[t]]==0&&Simplify[answer/.t->1]==2],Print["PASS DE-11"],AppendTo[failures,11];Print["FAIL DE-11"]];

(* DE-12 | Characteristic evolution | [6] *)
answer=First[MLLinear[{{1}},{Cos[y]},x]];
If[TrueQ[Simplify[D[answer,x]-answer]==0&&(answer/.x->0)==Cos[y]],Print["PASS DE-12"],AppendTo[failures,12];Print["FAIL DE-12"]];

(* DE-13 | Screened Green function | [5] *)
answer=-Take[MLGreen[{Exp[x],Exp[-x]},1,{x,0,1},{1,0,0},{1,0,0},s],2];
If[TrueQ[Simplify[D[answer[[2]]-answer[[1]],x]/.x->s]==1&&Simplify[answer[[1]]/.x->0]==0],Print["PASS DE-13"],AppendTo[failures,13];Print["FAIL DE-13"]];

(* DE-14 | Boundary lifting | [5] *)
answer=MLBoundarySolve[{1,x},1,{x,0,1},{1,0,1},{1,1,0},1,s];
If[TrueQ[Simplify[D[answer,{x,2}]+1]==0&&Simplify[(answer+D[answer,x])/.x->1]==0],Print["PASS DE-14"],AppendTo[failures,14];Print["FAIL DE-14"]];

(* DE-15 | Mixed walls and a periodic direction | [3,4] *)
answer=MLWave[{{"DN",0,Pi},{"P",-1,2*Pi}},{x,y},2,3,2,t];
If[TrueQ[Simplify[D[answer,{t,2}]-4*(D[answer,{x,2}]+D[answer,{y,2}])]==0],Print["PASS DE-15"],AppendTo[failures,15];Print["FAIL DE-15"]];

(* DE-16 | Fourier projection | [3] *)
answer=Table[MLProject[x,{{"DD",j,Pi}},{x}],{j,1,4}];
If[TrueQ[answer=={2,-1,2/3,-1/2}],Print["PASS DE-16"],AppendTo[failures,16];Print["FAIL DE-16"]];

(* DE-17 | Christoffel symbols in polar coordinates | [1,2] *)
answer=Simplify[MLConnectionChange[MLChart["Cartesian",{x,y}],{r*Cos[th],r*Sin[th]},{r,th},1,2,2]];
If[TrueQ[answer==-r&&answer==MLGamma[MLChart["Polar",{r,th}],1,2,2]],Print["PASS DE-17"],AppendTo[failures,17];Print["FAIL DE-17"]];

(* DE-18 | A scalar wave in spacetime | [1,2] *)
answer=MLLaplacian[MLChart["Minkowski",{t,x,y,z}],(t-x)^3];
If[TrueQ[Simplify[answer]==0],Print["PASS DE-18"],AppendTo[failures,18];Print["FAIL DE-18"]];

(* DE-19 | Reaction and diffusion | [3,6] *)
answer=MLCoupled[{{"DD",1,Pi}},{x},{{-1,0},{1,-2}},{{1,0},{0,2}},{1,0},t];
If[TrueQ[Simplify[D[answer,t]-{{-1,0},{1,-2}}.answer-{{1,0},{0,2}}.D[answer,{x,2}]]=={0,0}],Print["PASS DE-19"],AppendTo[failures,19];Print["FAIL DE-19"]];

(* DE-20 | Stage-to-stage transport | [6] *)
answer=MLLocalIVP[{-7*a/4+3*b/4,a-7*b/4+3*c/4,b-7*c/4},{a,b,c},{t,0},{1,0,0},5];
If[TrueQ[(answer/.t->0)=={1,0,0}&&(D[answer,t]/.t->0)=={-7/4,1,0}],Print["PASS DE-20"],AppendTo[failures,20];Print["FAIL DE-20"]];

(* DE-21 | Coupled nonlinear balances | [6] *)
answer=MLLocalIVP[{-a*b,a*b-b},{a,b},{t,0},{1,1},5];
If[TrueQ[And@@Table[Coefficient[Expand[D[Total[answer],t]+answer[[2]]],t,j]==0,{j,0,4}]],Print["PASS DE-21"],AppendTo[failures,21];Print["FAIL DE-21"]];

(* DE-22 | Independent variable and rate law | [6] *)
answer=MLIntegratingFactor[0,-3*t^2,{t,0},2,s];
If[TrueQ[Simplify[answer-2+t^3]==0],Print["PASS DE-22"],AppendTo[failures,22];Print["FAIL DE-22"]];

(* DE-23 | Factorized high-dimensional heat flow | [3,9] *)
answer=MLFactorHeat[{Table[{{{"DD",1,Pi},1},{{"DD",2,Pi},1/2}},{4}]},{x,y,z,w},1,t];
If[TrueQ[Simplify[(answer/.t->0)-Times@@((Sin[#]+Sin[2*#]/2)& /@ {x,y,z,w})]==0],Print["PASS DE-23"],AppendTo[failures,23];Print["FAIL DE-23"]];

(* DE-24 | Rank-six contraction | [9] *)
answer=MLTensorEntry[{Table[{1,2,3,4},{6}],Table[{2,2,2,2},{6}]},{1,2,3,4,2,1}];
If[TrueQ[answer==112],Print["PASS DE-24"],AppendTo[failures,24];Print["FAIL DE-24"]];
(* DE-25 | Characteristic coordinates | [4,6] *)
answer=MLCharacteristics[{4,-7,3},{x,y},f,g];
If[TrueQ[Simplify[4*D[answer,{x,2}]-7*D[answer,x,y]+3*D[answer,{y,2}]]==0],Print["PASS DE-25"],AppendTo[failures,25];Print["FAIL DE-25"]];

Print["Failures ",Length[failures]];
If[failures=!={},Exit[1]];
