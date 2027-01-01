// [displayHandle] call rsssGuiI_fnc_getGuiDatArray;
// returns: dat array of display
#include "..\defines.hpp"

params [
	["_display", nil, [displayNull]]
];

private ["_returnArray"];

if (_display == (rsssGui_dat_activeDialog # 0)) then {_returnArray = rsssGui_dat_activeDialog};
// ToDo: hud arrays check and seach

_returnArray
