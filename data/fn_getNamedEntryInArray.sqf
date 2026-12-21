// [dataArray, nameOfEntry] call cswgData_fnc_getNamedEntryInArray;
// returns: sub array with given name

params[
	["_dataArray", nil, [[]]],
	["_entryName", nil, [""]]
];

{
	if ((_x # 0) isEqualTo "player spawn") then {
		missionNamespace setVariable ["CSWG_FOB_playerSpawn", _x, true]
	};
} forEach _dataArray;