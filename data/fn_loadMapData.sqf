// [path] call cswgData_fnc_loadMapData;
// returns: data-array

params[
	["_path", nil, [""]]
];

private _mapName = worldName;
_path = _mapName +"\"+_path;
private _data = [_path] call cswgData_fnc_loadData;

_data