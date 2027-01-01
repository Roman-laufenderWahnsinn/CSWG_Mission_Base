// [diaplay, tabID, (trueToReenable)] call rsssGui_fnc_disableTab;
#include "..\defines.hpp"

params [
	["_display", nil, [displayNull]],
	["_tabID", -1, [1]],
	["_enable", false, [true]]
];

// [dialogHandle, anchorType, activeTab, [tab#1 ctrl, ctrl, ctrl, ...],[tab#2 ctrl, ...], ...]

private _datArray = [_display] call rsssGuiI_fnc_getGuiDatArray;

private _ctrlTab = (_datArray # (GUI_TABS_ARRAY_OFFSET + _tabID)) # 0;

_ctrlTab ctrlEnable _enable;
