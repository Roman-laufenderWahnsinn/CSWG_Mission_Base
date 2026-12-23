// [prefix, variable, data] call cswgData_fnc_saveData;

params[
	["_prefix", nil, [""]],
	["_variable", nil, [""]],
	["_data", nil, [[]]]
];

private _fullVariableName = "cswg" + _prefix + "_" + _variable;
diag_log ("[cswg info] cswgData_fnc_saveData saving variable: " + _fullVariableName);


missionProfileNamespace setVariable [_fullVariableName, _data];
saveMissionProfileNamespace;