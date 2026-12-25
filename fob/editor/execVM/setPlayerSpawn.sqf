// [pos2D, range] execVM "fob\editor\execVM\setPlayerSpawn.sqf";

params[
	["_pos2D", nil, [[]], [2,3]],
	["_range", 0, [0]]
];

if ((_range < 1) || (_range > 10)) exitWith {
	systemChat "Range is not in a valid range! Spawn not created.";
};
if (count _pos2D == 3) then {
	_pos2D deleteAt 2;
};

if !(["fobEditor_centre", _pos2D, _range] call cswgEditor_fnc_checkCircleInArea) exitWith {
	systemChat "You are not in the fob area, spawn not created!";
};

cswgFobEditor_dat_playerSpawn = ["player spawn", _pos2D, _range];
diag_log cswgFobEditor_dat_playerSpawn;
cswgFobEditor_arr_missingSettings deleteAt (cswgFobEditor_arr_missingSettings find "player spawn");