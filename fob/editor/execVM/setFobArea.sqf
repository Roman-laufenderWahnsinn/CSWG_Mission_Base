// [pos2D, range] execVM "fob\editor\execVM\setFobArea.sqf";

params[
	["_pos2D", nil, [[]], [2,3]],
	["_range", 0, [0]]
];

if (_range < 1) exitWith {
	systemChat "Range is not a valid number in meters! Area not created."
};
if (count _pos2D > 2) then {
	_pos2D deleteAt 2;
};
cswgFobEditor_dat_areaOfFob = ["circle area", _pos2D, _range];
cswgFobEditor_arr_missingSettings deleteAt (cswgFobEditor_arr_missingSettings find "fob area");
["needArea", true] call cswgGui_fnc_setEnable;
[cswgFobEditor_dat_areaOfFob, "#(0,0.5,1,0.5)", "fobEditor_centre"] call cswgEditor_fnc_showAreaOnMap;