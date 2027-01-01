// [display, ctrl] call rsssGuiI_fnc_registerInSystem;
#include "..\defines.hpp"

params [
	["_display", nil, [displayNull]],
	["_ctrl", nil, [controlNull]]
];

private _datArray = [_display] call rsssGuiI_fnc_getGuiDatArray;
private _activeTabIndex = (_datArray # 2) + GUI_TABS_ARRAY_OFFSET;
if (_activeTabIndex < 3) exitWith {}; // if we are in tab creation index is -1 aka 2 and we don't want to add to any list
if ((count _datArray) < (_activeTabIndex + 1)) then {
	_datArray pushBack [];
};
(_datArray # _activeTabIndex) pushBack _ctrl;
