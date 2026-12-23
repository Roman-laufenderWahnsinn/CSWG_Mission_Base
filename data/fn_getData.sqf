// [prefix, variable] call cswgData_fnc_getData;
// returns: loaded data

params[
	["_prefix", nil, [""]],
	["_variable", nil, [""]]
];


private _fullVariableName = "cswg" + _prefix + "_" + _variable;
diag_log ("[cswg info] cswgData_fnc_saveData loading variable: " + _fullVariableName);

private _data = missionProfileNamespace getVariable _fullVariableName;

_data