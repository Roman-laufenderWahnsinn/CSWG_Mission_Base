// [prefix, variable, data] call rsssData_fnc_saveData;

params [
	["_prefix", nil, [""]],
	["_variable", nil, [""]],
	["_data", nil, [[]]]
];

private _fullVariableName = "rsss" + _prefix + "_" + _variable;
diag_log ("[rsss info] rsssData_fnc_saveData saving variable: " + _fullVariableName);

missionProfileNamespace setVariable [_fullVariableName, _data];
saveMissionProfileNamespace;
