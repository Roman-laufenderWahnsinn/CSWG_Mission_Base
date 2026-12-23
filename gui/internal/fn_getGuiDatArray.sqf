// [displayHandle] call cswgGuiI_fnc_getGuiDatArray;
// returns: dat array of display
#include "..\defines.hpp"

params[
	["_display", nil, [displayNull]]
];

private ["_returnArray"];

if (_display == (cswgGui_dat_activeDialog # 0)) then {_returnArray = cswgGui_dat_activeDialog};
// ToDo: hud arrays check and seach

_returnArray