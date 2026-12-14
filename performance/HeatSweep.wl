(* Copyright (c) 2026 Guy Francis Mongelli, doing business as Mongelli Labs.
   All rights reserved for new original material. See ../RIGHTS.md.
   Model: homogeneous Dirichlet heat equation, finite sine series.
   Method references: ../guides/transport.md and Wolfram Dot, ParallelMap,
   LaunchKernels and CUDALink CUDADot documentation. *)
BeginPackage["MongelliHeatSweep`"];
MLHeatSweep::usage="MLHeatSweep[modes,coefficients,x,times,alpha,L,method] evaluates a finite sine-mode heat field. Methods: CPU, Parallel, CUDA (explicit opt-in). Rows are positions and columns are times.";
Begin["`Private`"];
finiteRealQ[v_]:=With[{z=N[v]},NumberQ[z]&&TrueQ[Im[z]==0]&&TrueQ[Abs[z]<Infinity]];
realListQ[v_]:=ListQ[v]&&Length[v]>0&&VectorQ[v,finiteRealQ];
MLHeatSweep[m_List,c_List,x_List,times_List,alpha_,len_,method_:"CPU"]:=Module[
 {basis,decays,value,ids={},rows,dims,ready},
 If[!VectorQ[m,(IntegerQ[#]&&1<=#<=100000)&]||Length[m]==0||
 Length[m]!=Length[DeleteDuplicates[m]]||Length[m]!=Length[c]||
 !realListQ[c]||!realListQ[x]||!realListQ[times]||
 !finiteRealQ[alpha]||!finiteRealQ[len]||!TrueQ[alpha>0&&len>0]||
 !AllTrue[x,(0<=#<=len)&]||!AllTrue[times,(#>=0)&]||
 Max[Length[m] Length[x],Length[m] Length[times],Length[x] Length[times]]>2000000,
 Return[Failure["InvalidInput",<||>]]];
 basis=Sin[Outer[Times,N[x/len],N[Pi m]]];
 decays=MapThread[Times,{N[c],Exp[-Outer[Times,N[alpha(Pi m/len)^2],N[times]]]}];
 dims={Length[x],Length[times]};
 Switch[method,
 "CPU",value=basis.decays,
 "Parallel",
 If[$KernelCount<2||Length[ParallelKernels["LocalKernels"]]!= $KernelCount,
 Return[Failure["LocalKernelsRequired",<||>]]];
 rows=Quiet[Check[With[{b=basis},ParallelMap[Function[col,{$KernelID,b.col}],Transpose[decays],DistributedContexts->None]],$Failed]];
 If[!ListQ[rows]||Length[rows]!=Length[times]||!AllTrue[rows,(ListQ[#]&&Length[#]==2&&IntegerQ[First[#]]&&First[#]>0)&],
 Return[Failure["ParallelExecutionFailed",<||>]]];
 ids=Sort[DeleteDuplicates[rows[[All,1]]]];value=Transpose[rows[[All,2]]],
 "CUDA",
 (* No implicit CPU substitution. Call only with CUDA resources already installed. *)
 ready=Quiet[Check[Needs["CUDALink`"];TrueQ[CUDALink`CUDAQ[]],False]];
 If[!TrueQ[ready],Return[Failure["CUDAUnavailable",<||>]]];
 value=Quiet[Check[CUDALink`CUDADot[basis,decays],$Failed]];
 If[value=!=$Failed&&!ListQ[value],value=Quiet[Check[Normal[value],$Failed]]],
 _,Return[Failure["UnknownMethod",<||>]]];
 If[!MatrixQ[value,finiteRealQ]||Dimensions[value]=!=dims,Return[Failure["InvalidResult",<||>]]];
 <|"Values"->value,"Method"->method,"KernelIDs"->ids,"Dimensions"->dims|>
 ];
MLHeatSweep[___]:=Failure["InvalidInput",<||>];
End[];
EndPackage[];
