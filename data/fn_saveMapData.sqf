// [prefix, variable, data] call rsssData_fnc_saveMapData;

params [
	["_prefix", nil, [""]],
	["_variable", nil, [""]],
	["_data", nil, [[]]]
];

private _fullVariableName = "rsss" + _prefix + "_" + worldName + "_" + _variable;
diag_log ("[rsss info] rsssData_fnc_saveMapData saving variable: " + _fullVariableName);

missionProfileNamespace setVariable [_fullVariableName, _data];
saveMissionProfileNamespace;
