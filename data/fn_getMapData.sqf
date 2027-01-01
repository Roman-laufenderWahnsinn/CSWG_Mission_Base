// [prefix, variable, data] call rsssData_fnc_getMapData;
// returns: loaded data

params [
	["_prefix", nil, [""]],
	["_variable", nil, [""]]
];

private _fullVariableName = "rsss" + _prefix + "_" + worldName + "_" + _variable;
diag_log ("[rsss info] rsssData_fnc_getMapData loading variable: " + _fullVariableName);

private _data = missionProfileNamespace getVariable _fullVariableName;

_data
