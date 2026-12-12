(* Copyright (c) 2026 Guy Francis Mongelli, doing business as Mongelli Labs.
   All rights reserved for original material. See ../RIGHTS.md.
   Method references [1] through [9] and conventions are in README.md. *)
BeginPackage["MongelliDE`"];
MLMetric::usage="MLMetric[q,g] stores a local metric, its inverse and a diagonal flag.";
MLChart::usage="MLChart[name,q] builds a metric. Unlisted names go to CoordinateChartData.";
MLJacobian::usage="MLJacobian[map,q] computes d(old coordinates)/d(new coordinates).";
MLPullback::usage="MLPullback[old,map,q] substitutes old coordinates then computes J^T g J.";
MLGamma::usage="MLGamma[geom,i,j,k] computes one connection component Gamma^i_jk.";
MLLaplacian::usage="MLLaplacian[geom,u] applies the scalar Laplace-Beltrami operator.";
MLChange::usage="MLChange[old,map,q,components,variance,index] changes tensor basis. Use 1 for upper and -1 for lower slots. components takes an index list.";
MLCovariant::usage="MLCovariant[geom,components,variance,index,j] differentiates one component along q_j.";
MLRadial::usage="MLRadial[u,r,d,l] reduces the d-dimensional Laplacian in angular degree l for r>0.";
MLFactorHeat::usage="MLFactorHeat[terms,q,k,t] evolves a sum of separated Fourier products without constructing the Cartesian mode grid.";
MLCharacteristics::usage="MLCharacteristics[{a,b,c},{x,y},f,g] solves a u_xx + b u_xy + c u_yy = 0 for constant coefficients, locally. Elliptic roots require analytic profiles.";
MLMode::usage="MLMode[{type,n,L},x] gives {basis,eigenvalue,squared norm} on [0,L] for DD, NN, DN, ND or P.";
MLRobin::usage="MLRobin[{a,b},{c,d},L,k,x] gives {left mode,right residual,eigenvalue} with coordinate derivatives.";
MLBasis::usage="MLBasis[axes,q] makes one product basis, sum eigenvalue and product norm squared.";
MLProject::usage="MLProject[f,axes,q] integrates one real box Fourier coefficient.";
MLProjectTerms::usage="MLProjectTerms[terms,axes,q] projects sums of univariate products.";
MLHeat::usage="MLHeat[axes,q,amplitude,k,t] evolves one heat mode.";
MLWave::usage="MLWave[axes,q,position,velocity,c,t] evolves one wave mode.";
MLPoisson::usage="MLPoisson[axes,q,forcing,mean] solves -Laplacian[u]=f for one mode.";
MLSeries::usage="MLSeries[model,rows,q,t,p] sums selected {axes,coefficient[,velocity]} rows. p is diffusivity, speed or prescribed mean.";
MLLinear::usage="MLLinear[A,u0,t] solves u'=A.u from t=0.";
MLForced::usage="MLForced[A,u0,source,s,t] adds a vector source in dummy variable s.";
MLCoupled::usage="MLCoupled[axes,q,A,B,u0,t] evolves u_t=A.u+B.Laplacian[u] in a shared box eigenmode.";
MLGreen::usage="MLGreen[{u,v},p,{x,a,b},left,right,s] returns two Green branches and a lift for -(p y')'+q y given a homogeneous fundamental pair.";
MLBoundarySolve::usage="MLBoundarySolve[pair,p,{x,a,b},left,right,f,s] integrates Green branches against f(x). Boundary triples are {value weight,derivative weight,data}.";
MLHeatKernel::usage="MLHeatKernel[q,source,k,t] returns the Euclidean heat kernel for k,t>0.";
MLFreeGreen::usage="MLFreeGreen[r,d] solves -Laplacian[G]=delta at distance r>0.";
MLIntegratingFactor::usage="MLIntegratingFactor[a,f,{x,x0},y0,s] solves y'+a(x)y=f(x) using dummy s.";
MLConnectionChange::usage="MLConnectionChange[old,map,q,i,j,k] transforms Gamma using Jacobian and Hessian terms.";
MLTwoPoint::usage="MLTwoPoint[A,f,{t,a,b},L,R,g,s] solves y'=A.y+f(t) with constant A and L.y(a)+R.y(b)=g.";
MLLocalIVP::usage="MLLocalIVP[rhs,fields,{t,origin},initial,n] constructs local order-n Taylor polynomials for an analytic vector field.";
MLTaylorODE::usage="MLTaylorODE[c,f,{x,x0},initial,n] gives the Taylor polynomial through degree n for a regular linear ODE with polynomial data, ascending derivative order and unscaled initial derivatives.";
MLCompanion::usage="MLCompanion[coeffs,f] reduces a scalar linear ODE to first order. Supply coefficients in ascending derivative order.";
MLSeparated::usage="MLSeparated[model,mode,lambda,amplitude,velocity,p,t] evolves a supplied eigenfunction of -Delta.";
MLRadialHeat::usage="MLRadialHeat[r,t,d,l,k,diff] returns the regular Bessel radial factor in a d-ball. Select k using the boundary condition.";
MLTensorEntry::usage="MLTensorEntry[terms,idx] evaluates one entry of a sum of tensor products of factor vectors.";
MLNative::usage="MLNative[method,eqns,fields,variables,seconds] runs a bounded native Symbolic or Numeric solve.";
MLMetric::bad="Invalid dimensions, indices, singular geometry or incompatible data in `1`.";
MLNative::absent="A native Wolfram solver is unavailable in this runtime.";
Begin["`Private`"];
bad[name_]:=(Message[MLMetric::bad,name];$Failed);
coordsQ[q_]:=ListQ[q]&&Length[q]>0&&Length[DeleteDuplicates[q]]==Length[q]&&And@@(Head[#]===Symbol& /@ q);
squareQ[g_,d_]:=MatrixQ[g]&&Dimensions[g]==={d,d};
idxQ[i_,d_]:=IntegerQ[i]&&1<=i<=d;
diagQ[m_]:=m===DiagonalMatrix[Diagonal[m]];
inv[m_]:=If[diagQ[m],DiagonalMatrix[1/Diagonal[m]],Inverse[m]];
(* [1,2] A metric is local. Exclude symbolic zeros of det(g) from the patch. *)
MLMetric[q_List,g_List]:=Module[{n=Length[q],di},
 If[!coordsQ[q]||!squareQ[g,n]||!And@@(TrueQ[Simplify[#]==0]& /@ Flatten[g-Transpose[g]]),Return[bad["metric"]]];
 di=diagQ[g];
 If[If[di,Or@@(TrueQ[#==0]& /@ Diagonal[g]),TrueQ[Simplify[Det[g]]==0]],Return[bad["singular metric"]]];
 {q,g,inv[g],di}];
MLChart[name_,q_List]:=Module[{d=Length[q],h,g},
 If[!coordsQ[q],Return[bad["coordinates"]]];
 g=Which[
 name==="Cartesian",IdentityMatrix[d],
 name==="Minkowski",DiagonalMatrix[Join[{-1},Table[1,{d-1}]]],
 MemberQ[{"Polar","Spherical","Hyperspherical"},name],
 If[(name==="Polar"&&d!=2)||(name==="Spherical"&&d!=3)||d<2,Return[bad["chart dimension"]]];
 h=1;DiagonalMatrix[Join[{1},Table[h=h*If[j==2,q[[1]]^2,Sin[q[[j-1]]]^2];h,{j,2,d}]]],
 name==="Cylindrical"&&d>=3,DiagonalMatrix[Join[{1,q[[1]]^2},Table[1,{d-2}]]],
 name==="LogPolar"&&d==2,Exp[2*q[[1]]]*IdentityMatrix[2],
 name==="Parabolic"&&d==2,(q[[1]]^2+q[[2]]^2)*IdentityMatrix[2],
 name==="Elliptic"&&d==2,(Sinh[q[[1]]]^2+Sin[q[[2]]]^2)*IdentityMatrix[2],
 name==="Toroidal"&&d==3,DiagonalMatrix[{1,1,Sinh[q[[1]]]^2}]/(Cosh[q[[1]]]-Cos[q[[2]]])^2,
 True,Quiet[Check[System`CoordinateChartData[If[StringQ[name],{name,d},name],"Metric",q],$Failed]]];
 If[!squareQ[g,d],Return[bad["unsupported chart or dimension"]]];MLMetric[q,g]];
MLJacobian[map_List,q_List]:=Table[D[map[[i]],q[[j]]],{i,Length[map]},{j,Length[q]}];
MLPullback[old_List,map_List,q_List]:=Module[{j,g},
 If[Length[map]!=Length[old[[1]]]||!coordsQ[q],Return[bad["pullback"]]];
 j=MLJacobian[map,q];g=old[[2]]/.Thread[old[[1]]->map];
 MLMetric[q,Simplify[Transpose[j].g.j]]];
MLGamma[z_List,i_Integer,j_Integer,k_Integer]:=Module[{q=z[[1]],g=z[[2]],gi=z[[3]],indices},
 If[!And@@(idxQ[#,Length[q]]& /@ {i,j,k}),Return[bad["connection indices"]]];
 indices=If[z[[4]],{i},Select[Range[Length[q]],gi[[i,#]]=!=0&]];
 Total[Table[gi[[i,m]]*(D[g[[m,k]],q[[j]]]+D[g[[m,j]],q[[k]]]-D[g[[j,k]],q[[m]]])/2,{m,indices}]]];
(* d log sqrt(|g|) = tr(g^-1 dg)/2. Avoid building the full connection. *)
MLLaplacian[z_List,u_]:=Module[{q=z[[1]],g=z[[2]],gi=z[[3]],d=Length[z[[1]]],flux,trace},
 If[z[[4]],
  Total[Table[flux=gi[[i,i]]*D[u,q[[i]]];
   If[flux===0,0,D[flux,q[[i]]]+flux*Total[Table[gi[[k,k]]*D[g[[k,k]],q[[i]]],{k,d}]]/2],{i,d}]],
  Total[Table[flux=Total[Table[gi[[i,j]]*D[u,q[[j]]],{j,d}]];
   trace=Total[Flatten[Table[gi[[j,k]]*D[g[[k,j]],q[[i]]],{j,d},{k,d}]]];
   D[flux,q[[i]]]+flux*trace/2,{i,d}]]]];
slotsQ[v_,a_,d_]:=Length[v]==Length[a]&&And@@(MemberQ[{-1,1},#]& /@ v)&&And@@(idxQ[#,d]& /@ a);
MLCovariant[z_List,f_,v_List,a_List,j_Integer]:=Module[{d=Length[z[[1]]],x},
 If[!slotsQ[v,a,d]||!idxQ[j,d],Return[bad["tensor indices"]]];
 x=z[[1,j]];
 D[f[a],x]+Total[Flatten[Table[With[{c=If[v[[b]]==1,MLGamma[z,a[[b]],j,m],-MLGamma[z,m,j,a[[b]]]]},
 If[c===0,0,c*f[ReplacePart[a,b->m]]]],{b,Length[a]},{m,d}]]]];
MLChange[old_List,map_List,q_List,f_,v_List,a_List]:=Module[{d=Length[q],j,ji,rules,step},
 If[Length[map]!=d||Length[old[[1]]]!=d||!coordsQ[q]||!slotsQ[v,a,d],Return[bad["change of basis"]]];
 j=MLJacobian[map,q];If[TrueQ[Simplify[Det[j]]==0],Return[bad["singular Jacobian"]]];
 ji=inv[j];rules=Thread[old[[1]]->map];
 step[b_,ii_]:=If[b>Length[a],f[ii]/.rules,
   Total[Table[With[{c=If[v[[b]]==1,ji[[a[[b]],m]],j[[m,a[[b]]]]]},
     If[c===0,0,c*step[b+1,Append[ii,m]]]],{m,d}]]];
 step[1,{}]];
MLRadial[u_,r_Symbol,d_Integer,l_Integer:0]:=If[d>=2&&l>=0,
 D[u,{r,2}]+(d-1)*D[u,r]/r-l*(l+d-2)*u/r^2,bad["radial mode"]];

(* [3,4] Only the requested modes are formed. P uses a real signed index. *)
MLMode[{bc_String,n_Integer,len_},x_]:=Module[{k},
 If[TrueQ[len<=0],Return[bad["interval length"]]];
 Which[
 bc==="DD"&&n>=1,k=n Pi/len;{Sin[k x],k^2,len/2},
 bc==="NN"&&n>=0,k=n Pi/len;{Cos[k x],k^2,If[n==0,len,len/2]},
 bc==="DN"&&n>=0,k=(n+1/2) Pi/len;{Sin[k x],k^2,len/2},
 bc==="ND"&&n>=0,k=(n+1/2) Pi/len;{Cos[k x],k^2,len/2},
 bc==="P",k=2 Abs[n] Pi/len;{If[n<0,Sin[k x],Cos[k x]],k^2,If[n==0,len,len/2]},
 True,bad["mode family or index"]]];
MLMode[_,_]:=bad["mode specification"];
MLRobin[{a_,b_},{c_,d_},len_,k_,x_Symbol]:=Module[{u},
 If[TrueQ[len<=0]||TrueQ[a==0&&b==0]||TrueQ[c==0&&d==0],Return[bad["Robin data"]]];
 u=If[TrueQ[k==0],b-a*x,b*Cos[k*x]-a*Sin[k*x]/k];
 {u,Simplify[(c*u+d*D[u,x])/.x->len],k^2}];
modes[axes_,q_]:=Module[{m},
 If[Length[axes]!=Length[q]||!coordsQ[q],Return[bad["box dimensions"]]];
 m=MapThread[MLMode,{axes,q}];If[MemberQ[m,$Failed],$Failed,m]];
MLBasis[axes_List,q_List]:=Module[{m=modes[axes,q]},
 If[m===$Failed,$Failed,{Times@@m[[All,1]],Total[m[[All,2]]],Times@@m[[All,3]]}]];
MLProject[f_,axes_List,q_List]:=Module[{b=MLBasis[axes,q],res},
 If[b===$Failed,Return[$Failed]];
 res=f*b[[1]];Do[With[{u=q[[i]],h=axes[[i,3]]},res=Integrate[res,{u,0,h}]],{i,Length[q]}];res/b[[3]]];
MLProjectTerms[terms_List,axes_List,q_List]:=Module[{m=modes[axes,q],d=Length[q],ok},
 If[m===$Failed,Return[$Failed]];
 If[!And@@(ListQ[#]&&Length[#]==d& /@ terms),Return[bad["separation rank data"]]];
 ok=And@@Flatten[Table[FreeQ[row[[i]],q[[j]]]||i==j,{row,terms},{i,d},{j,d}]];
 If[!ok,Return[bad["nonseparable factor"]]];
 Total[Table[Times@@Table[With[{x=q[[i]],h=axes[[i,3]],p=m[[i,1]],v=row[[i]]},
  Integrate[p*v,{x,0,h}]/m[[i,3]]],{i,d}],{row,terms}]]];
MLHeat[axes_List,q_List,a_,k_,t_]:=Module[{b=MLBasis[axes,q]},
 If[b===$Failed,$Failed,MLSeparated["Heat",b[[1]],b[[2]],a,0,k,t]]];
MLWave[axes_List,q_List,a_,v_,c_,t_]:=Module[{b=MLBasis[axes,q]},
 If[b===$Failed,$Failed,MLSeparated["Wave",b[[1]],b[[2]],a,v,c,t]]];
MLPoisson[axes_List,q_List,f_,mean_:0]:=Module[{b=MLBasis[axes,q]},
 If[b===$Failed,Return[$Failed]];
 If[TrueQ[b[[2]]==0],If[TrueQ[Simplify[f]==0],mean,bad["nonzero or unverified mean forcing"]],f*b[[1]]/b[[2]]]];
MLSeries[model_String,rows_List,q_List,t_,p_]:=Module[{v,h},
 If[!MemberQ[{"Heat","Poisson","Wave"},model]||rows==={},Return[bad["series model"]]];
 h=If[model==="Wave",3,2];
 If[!And@@(ListQ[#]&&Length[#]==h&&ListQ[First[#]]& /@ rows),Return[bad["series rows"]]];
 If[Length[DeleteDuplicates[rows[[All,1]]]]!=Length[rows],Return[bad["repeated mode"]]];
 If[!And@@(Length[#]==Length[q]&&And@@(MatchQ[#,{_String,_Integer,_}]& /@ #)& /@ rows[[All,1]]),Return[bad["series axes"]]];
 If[Length[DeleteDuplicates[Table[r[[1,All,{1,3}]],{r,rows}]]]!=1,Return[bad["mixed domains"]]];
 v=Table[Switch[model,"Heat",MLHeat[r[[1]],q,r[[2]],p,t],
 "Wave",MLWave[r[[1]],q,r[[2]],r[[3]],p,t],
 "Poisson",MLPoisson[r[[1]],q,r[[2]],p]],{r,rows}];
 If[MemberQ[v,$Failed],$Failed,Total[v]]];
(* [3,9] Each rank term is a product of univariate Fourier sums. For
   constant scalar diffusivity the Cartesian heat semigroup factorizes. *)
MLFactorHeat[terms_List,q_List,k_,t_]:=Module[{d=Length[q],v,all,ok,term},
 If[terms==={}||!coordsQ[q]||!And@@(ListQ[#]&&Length[#]==d& /@ terms),Return[bad["heat factors"]]];
 ok=And@@Flatten[Table[ListQ[fac]&&Length[fac]>0&&And@@(MatchQ[#,{{_String,_Integer,_},_}]& /@ fac),{row,terms},{fac,row}]];
 If[!ok,Return[bad["factor modes"]]];
 Do[all=Join@@terms[[All,i]];
 If[Length[DeleteDuplicates[all[[All,1,{1,3}]]]]!=1,ok=False],{i,d}];
 If[!ok||!And@@(FreeQ[terms,#]& /@ q)||If[Head[t]===Symbol,!FreeQ[terms,t],False],Return[bad["incompatible heat factors"]]];
 v=Table[Table[term=({{#[[1]]},#[[2]]}& /@ row[[i]]);
  MLSeries["Heat",term,{q[[i]]},t,k],{i,d}],{row,terms}];
 If[FreeQ[v,$Failed],Total[Times@@#& /@ v],$Failed]];

(* Principal part only. Use the full coefficient b of u_xy, not half of it.
   Distinct roots yield characteristic profiles, a repeated root adds x g. *)
MLCharacteristics[{a_,b_,c_},{x_Symbol,y_Symbol},f_,g_]:=Module[{disc,m},
 If[x===y||!FreeQ[{a,b,c},x]||!FreeQ[{a,b,c},y],Return[bad["nonconstant principal part"]]];
 If[TrueQ[a==0],
  Return[If[TrueQ[c==0],If[TrueQ[b==0],bad["zero operator"],f[x]+g[y]],
   MLCharacteristics[{c,b,a},{y,x},f,g]]]];
 disc=Simplify[b^2-4*a*c];m=-b/(2*a);
 If[TrueQ[disc==0],f[y+m*x]+x*g[y+m*x],
  f[y+(m+Sqrt[disc]/(2*a))*x]+g[y+(m-Sqrt[disc]/(2*a))*x]]];

(* [5,6] Constant coefficient vector propagators. No assumption that A and B commute. *)
prop[a_,t_]:=If[diagQ[a],DiagonalMatrix[Exp[t*Diagonal[a]]],MatrixExp[t*a]];
MLLinear[a_List,u_List,t_]:=If[Length[u]>0&&squareQ[a,Length[u]]&&VectorQ[u]&&
 If[Head[t]===Symbol,FreeQ[{a,u},t],True],prop[a,t].u,bad["constant system"]];
MLForced[a_List,u_List,f_List,s_Symbol,t_Symbol]:=Module[{init=MLLinear[a,u,t],v},
 If[init===$Failed||!VectorQ[f]||Length[f]!=Length[u]||s===t||!FreeQ[{a,u},s]||!FreeQ[f,t],Return[bad["source variables"]]];
 v=prop[a,t-s].f;init+(Integrate[#,{s,0,t}]& /@ v)];
MLIntegratingFactor[a_,f_,{x_Symbol,x0_},u0_,s_Symbol]:=Module[{mu},
 If[s===x||!FreeQ[{a,f,x0,u0},s],Return[bad["dummy variable"]]];
 mu=Exp[Integrate[a/.x->s,{s,x0,x}]];
 (u0+Integrate[(mu*f)/.x->s,{s,x0,x}])/mu];
MLCoupled[axes_List,q_List,a_List,b_List,u_List,t_]:=Module[{m=MLBasis[axes,q],v},
 If[m===$Failed||!squareQ[a,Length[u]]||!squareQ[b,Length[u]]||!And@@(FreeQ[{a,b,u},#]& /@ q),Return[bad["coupled system"]]];
 v=MLLinear[a-m[[2]]*b,u,t];If[v===$Failed,$Failed,m[[1]]*v]];
(* [5] The boundary rows use increasing-coordinate derivatives on both ends.
   For -D[p D[y,x],x]+q y the flux jump is -1. *)
MLGreen[{u_,v_},p_,{x_Symbol,a_,b_},{al_,bl_,fl_},{ar_,br_,fr_},s_Symbol]:=
 Module[{pair={u,v},du,l,r,mat,yl,yr,det,w,lift,den},
 If[x===s||TrueQ[b<=a]||!FreeQ[{pair,p,a,b,al,bl,fl,ar,br,fr},s]||
 !FreeQ[{a,b,al,bl,fl,ar,br,fr},x],Return[bad["boundary variables"]]];
 du=D[pair,x];l=(al*pair+bl*du)/.x->a;r=(ar*pair+br*du)/.x->b;
 mat={l,r};det=Simplify[Det[mat]];w=Simplify[p*(u*du[[2]]-du[[1]]*v)];
 If[TrueQ[det==0]||TrueQ[w==0]||!TrueQ[Simplify[D[w,x]]==0],Return[bad["singular boundary map or invalid weighted Wronskian"]]];
 yl=l[[2]]*u-l[[1]]*v;yr=r[[2]]*u-r[[1]]*v;
 lift=pair.(Inverse[mat].{fl,fr});den=-det*(w/.x->s);
 {yl*(yr/.x->s)/den,(yl/.x->s)*yr/den,lift}];
MLBoundarySolve[pair_List,p_,range:{x_Symbol,a_,b_},l_List,r_List,f_,s_Symbol]:=
 Module[{g,h},
 If[Length[pair]!=2||Length[l]!=3||Length[r]!=3||!FreeQ[f,s],Return[bad["boundary data"]]];
 g=MLGreen[pair,p,range,l,r,s];If[g===$Failed,Return[$Failed]];
 h=f/.x->s;
 g[[3]]+Integrate[g[[2]]*h,{s,a,x}]+Integrate[g[[1]]*h,{s,x,b}]];
MLHeatKernel[q_List,y_List,k_,t_]:=If[Length[q]==Length[y]&&Length[q]>0&&!TrueQ[k<=0]&&!TrueQ[t<=0],
 Exp[-(q-y).(q-y)/(4*k*t)]/(4*Pi*k*t)^(Length[q]/2),bad["heat kernel"]];
MLFreeGreen[r_,d_Integer]:=Which[d<1||TrueQ[r<=0],bad["distance or dimension"],
 d==1,-r/2,d==2,-Log[r]/(2*Pi),True,Gamma[d/2]*r^(2-d)/(2*(d-2)*Pi^(d/2))];
(* [7] Native solver adapter for explicit equations, conditions and ranges.
   A timeout, unavailable solver or unevaluated call is not a solution. *)
MLNative[method_String,eq_List,fields_,vars_List,seconds_Integer:30]:=Module[{ans},
 If[seconds<1||eq==={}||vars==={}||!MemberQ[{"Symbolic","Numeric"},method],Return[bad["native solver request"]]];
 If[StringContainsQ[$Version,"Mathics"],Message[MLNative::absent];Return[$Failed]];
 ans=TimeConstrained[If[method==="Symbolic",System`DSolveValue[eq,fields,vars],
 Apply[System`NDSolveValue,Join[{eq,fields},vars]]],seconds,$Aborted];
 If[ans===$Aborted||ans===$Failed||!FreeQ[ans,_System`DSolveValue|_System`NDSolveValue],$Failed,ans]];

(* [1] The Hessian term distinguishes this operation from a tensor transformation. *)
MLConnectionChange[old_List,map_List,q_List,i_Integer,j_Integer,k_Integer]:=Module[{d=Length[q],jac,ji,sub},
 If[Length[map]!=d||Length[old[[1]]]!=d||!coordsQ[q]||!And@@(idxQ[#,d]& /@ {i,j,k}),Return[bad["connection change"]]];
 jac=MLJacobian[map,q];If[TrueQ[Simplify[Det[jac]]==0],Return[bad["singular map"]]];
 ji=inv[jac];sub=Thread[old[[1]]->map];
 Total[Table[If[ji[[i,h]]===0,0,ji[[i,h]]*(D[map[[h]],q[[j]],q[[k]]]+
 Total[Flatten[Table[If[jac[[m,j]]===0||jac[[n,k]]===0,0,
 jac[[m,j]]*jac[[n,k]]*(MLGamma[old,h,m,n]/.sub)],{m,d},{n,d}]]])],{h,d}]]];
MLCompanion[c_List,f_]:=Module[{n=Length[c]-1},
 If[n<1||TrueQ[Last[c]==0],Return[bad["highest derivative"]]];
 {Join[Rest[IdentityMatrix[n]],{-Most[c]/Last[c]}],Join[Table[0,{n-1}],{f/Last[c]}]}];
MLTwoPoint[a_List,f_List,{t_Symbol,lo_,hi_},l_List,r_List,g_List,s_Symbol]:=
 Module[{n=Length[g],w,part,bm,y0},
 If[n==0||!And@@(squareQ[#,n]& /@ {a,l,r})||Length[f]!=n||s===t||
 !FreeQ[{f,a,lo,hi,l,r,g},s]||!FreeQ[{a,lo,hi,l,r,g},t]||TrueQ[hi<=lo],Return[bad["two point data"]]];
 w=prop[a,t-s].(f/.t->s);
 part=Integrate[#,{s,lo,t}]& /@ w;
 bm=l+r.prop[a,hi-lo];If[TrueQ[Simplify[Det[bm]]==0],Return[bad["singular endpoint map"]]];
 y0=inv[bm].(g-r.(part/.t->hi));prop[a,t-lo].y0+part];
MLSeparated[model_String,phi_,lam_,a_,v_,p_,t_]:=Module[{w},
 Switch[model,"Heat",a*phi*Exp[-p*lam*t],
 "Wave",w=p*Sqrt[lam];phi*If[TrueQ[w==0],a+v*t,a*Cos[w*t]+v*Sin[w*t]/w],
 "Poisson",If[TrueQ[lam==0],bad["null eigenvalue, specify gauge separately"],a*phi/lam],
 _,bad["separated model"]]];
(* [8] Regular-at-origin radial factor for positive wavenumber. *)
MLRadialHeat[r_,t_,d_Integer,l_Integer,k_,diff_]:=If[d<2||l<0||TrueQ[k<=0],bad["ball mode"],
 r^(1-d/2)*BesselJ[l+d/2-1,k*r]*Exp[-diff*k^2*t]];
(* [9] For R products and rank m use R m factors instead of d^m entries. *)
MLTensorEntry[terms_List,idx_List]:=Module[{m=Length[idx],valid},
 valid=And@@Table[ListQ[row]&&Length[row]==m&&And@@Table[VectorQ[row[[j]]]&&idxQ[idx[[j]],Length[row[[j]]]],{j,m}],{row,terms}];
 If[!valid,Return[bad["factored tensor"]]];
 Total[Table[Times@@Table[row[[j,idx[[j]]]],{j,m}],{row,terms}]]];
(* [6] Coefficient matching at an ordinary point. Only the new
   coefficient is unknown at each order, so no dense linear solve is needed. *)
MLTaylorODE[c_List,f_,{x_Symbol,x0_},initial_List,n_Integer]:=Module[
 {m=Length[c]-1,h,a,b,coef,lead,known,vals},
 If[m<1||n<m||Length[initial]!=m||!FreeQ[{initial,x0},x]||
 !And@@(PolynomialQ[#,x]& /@ Append[c,f]),Return[bad["Taylor data"]]];
 a=Expand[#/.x->h+x0]& /@ c;b=Expand[f/.x->h+x0];lead=Coefficient[Last[a],h,0];
 If[TrueQ[Simplify[lead]==0],Return[bad["singular expansion point"]]];
 vals=Table[initial[[j+1]]/j!,{j,0,m-1}];
 Do[
  known=Total[Flatten[Table[
   If[j==m&&k==0,0,Coefficient[a[[j+1]],h,k]*vals[[p-k+j+1]]*(p-k+j)!/(p-k)!],
   {j,0,m},{k,0,p}]]];
  coef=(Coefficient[b,h,p]-known)*p!/(lead*(p+m)!);
  AppendTo[vals,coef],{p,0,n-m}];
 Total[Table[vals[[j+1]]*(x-x0)^j,{j,0,n}]]];

(* Analytic vector fields, including coupled nonlinear mass and energy balances.
   Taylor matching is local and supplies no global error bound. *)
MLLocalIVP[rhs_List,fields_List,{t_Symbol,origin_},initial_List,n_Integer]:=Module[
 {h,y=initial,rules,g,dc},
 If[n<1||!coordsQ[fields]||MemberQ[fields,t]||Length[fields]!=Length[rhs]||
 !VectorQ[initial]||Length[fields]!=Length[initial]||!FreeQ[{initial,origin},t]||
 !And@@(FreeQ[{initial,origin},#]& /@ fields),Return[bad["local expansion data"]]];
 Do[rules=Join[Thread[fields->y],{t->origin+h}];g=rhs/.rules;
  dc=(Coefficient[If[PolynomialQ[#,h],Expand[#],Normal[Series[#,{h,0,j}]]],h,j]& /@ g);
  y=y+dc*h^(j+1)/(j+1),{j,0,n-1}];
 If[!FreeQ[y,Indeterminate|ComplexInfinity|_DirectedInfinity|_SeriesData],$Failed,y/.h->t-origin]];

End[];
EndPackage[];
