(* Copyright (c) 2026 Guy Francis Mongelli. Mongelli Labs. All rights reserved.
   Measures construction of an exact symbolic expression in a fresh session.
   No full Cartesian expansion is attempted above dimension 3. *)
Get["equations/MongelliDE.wl"];
vars={x1,x2,x3,x4,x5,x6,x7,x8,x9,x10,x11,x12};
fac=Table[{{"DD",j,Pi},1/j},{j,1,4}];
Print["dimension,factors,full_modes,leaf_count,seconds,full_check"];
Do[
 q=Take[vars,d];
 tim=AbsoluteTiming[expr=MLFactorHeat[{Table[fac,{d}]},q,1,t];][[1]];
 result="not expanded";
 If[d<=3,
  rows=Table[{({"DD",#,Pi}& /@ tu),1/(Times@@tu)},{tu,Tuples[Range[4],d]}];
  expanded=MLSeries["Heat",rows,q,t,1];
  result=If[TrueQ[Simplify[Expand[expr-expanded]]==0],"exact","failed"]];
 Print[d,",",4*d,",",4^d,",",LeafCount[expr],",",N[tim],",",result],
 {d,{1,2,3,4,6,8,12}}];
