// [varName, path] spawn cswgData_fnc_preLoadData;

params[
	["_varName", nil, [""]],
	["_path", nil, [""]]
];

private _data = [_path] call cswgData_fnc_loadData;

missionNamespace setVariable [_varName, _data, false];
