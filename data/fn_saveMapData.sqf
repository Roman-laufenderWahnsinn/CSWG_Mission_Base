// [prefix, variable, data] call cswgData_fnc_saveMapData;

params[
	["_prefix", nil, [""]],
	["_variable", nil, [""]],
	["_data", nil, [[]]]
];

private _fullVariableName = "cswg" + _prefix + "_" + worldName + "_" + _variable;
diag_log ("[cswg info] cswgData_fnc_saveMapData saving variable: " + _fullVariableName);


missionProfileNamespace setVariable [_fullVariableName, _data];
saveMissionProfileNamespace;