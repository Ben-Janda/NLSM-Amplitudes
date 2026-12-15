(* ::Package:: *)

BeginPackage["Reduction`"];

parseFormOutput::usage =
	"parseFormOutput[path] reads a FORM output text file and converts s(...), Is(...) into Mathematica expression.";
	
kinematicRules::usage =
	"kinematicRules[n] returns massless n-point momentum conservation and expansion rules.";
	
reduceNpt::usage =
	"reduceNpt[expr, n] aplies n-point kinematic rules and collects terms by zeta2, zeta3, zeta5, zeta7 using Together.";
	
s::usage = "s[i, j] denotes the Mandelstam invariant s_{ij}.";
Is::usage = "Is[idx...] denotes the inverse Mandelstam denominator 1/s_{idx...}.";
zeta2::usage = "Formal symbol for zeta(2).";
zeta3::usage = "Formal symbol for zeta(3).";
zeta5::usage = "Formal symbol for zeta(5).";
zeta7::usage = "Formal symbol for zeta(7).";
	
Begin["`Private`"];

symS[i_Integer,i_Integer] := 0;
symS[i_Integer,j_Integer] := s @@ Sort[{i,j}];

parseFormOutput[path_String] := Module[{raw, body, cleaned},
	raw = Import[path, "Text"];
	body = StringCases[raw,
		"[Z" ~~ Except["]"] ... ~~ "]" ~~ WhitespaceCharacter .. ~~
			"=" ~~ Shortest[b__] ~~ ";" :> b];
	If[body === {}, Return[$Failed]];
	cleaned = StringReplace[First[body], {"\\" -> "", WhitespaceCharacter -> ""}];
	cleaned = StringReplace[cleaned,
		RegularExpression["\\b(Is|s)\\(([^()]+)\\)"] -> "$1[$2]"];
		ToExpression[cleaned, InputForm]
	];
	
canonRules = {
	s[i_Integer, j_Integer] :> symS[i, j],
	Is[idx__Integer] :> 1/Total[symS @@@ Subsets[{idx}, {2}]]
};

kinematicRules[n_Integer /; n >= 3] := Module[{eqs, elim},
	eqs = Table[Sum[symS[i,j], {j,n}] == 0, {i,n}];
	elim = Append[Table[symS[i,n],{i, n-1}], symS[n-2, n-1]];
	sol = First @ Solve[eqs, elim];
	{canonRules, First @ Solve[eqs, elim]}
];

(* Select kinematic basis for 6pt to further reduce the long expressions *)
kinematicRules[6] = {
	canonRules,
	{
		s[1,3] -> s[1,2,3] - s[1,2] - s[2,3],
	    s[2,4] -> s[2,3,4] - s[2,3] - s[3,4],
	    s[3,5] -> s[3,4,5] - s[3,4] - s[4,5],
	    s[4,6] -> s[1,2,3] - s[4,5] - s[5,6],
	    s[1,5] -> s[2,3,4] - s[5,6] - s[1,6],
	    s[2,6] -> s[3,4,5] - s[1,6] - s[1,2],
	    s[1,4] -> s[2,3] + s[5,6] - s[1,2,3] - s[2,3,4],
	    s[2,5] -> s[3,4] + s[1,6] - s[2,3,4] - s[3,4,5],
	    s[3,6] -> s[4,5] + s[1,2] - s[3,4,5] - s[1,2,3]
	}
};

reduceNpt[expr_, n_Integer] := Module[{canon, sol},
	{canon, sol} = kinematicRules[n];
	Collect[expr /. canon /. sol, {zeta2, zeta3, zeta5, zeta7}, Together]
];

End[];

EndPackage[];
