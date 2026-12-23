// [prefix, variable, data] call cswgData_fnc_getMapData;
// returns: loaded data

params[
	["_prefix", nil, [""]],
	["_variable", nil, [""]]
];

private _fullVariableName = "cswg" + _prefix + "_" + worldName + "_" + _variable;
diag_log ("[cswg info] cswgData_fnc_getMapData loading variable: " + _fullVariableName);

private _data = missionProfileNamespace getVariable _fullVariableName;

_data