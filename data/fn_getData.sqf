// [prefix, variable] call rsssData_fnc_getData;
// returns: loaded data

params [
	["_prefix", nil, [""]],
	["_variable", nil, [""]]
];

private _fullVariableName = "rsss" + _prefix + "_" + _variable;
diag_log ("[rsss info] rsssData_fnc_getData loading variable: " + _fullVariableName);

private _data = missionProfileNamespace getVariable _fullVariableName;

_data
