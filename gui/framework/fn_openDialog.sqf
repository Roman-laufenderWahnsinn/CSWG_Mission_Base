// [dialogType, anchorType(opt), tabNameArray(opt)] call rsssGui_fnc_openDialog;
// returns: dialog handle
#include "..\defines.hpp"

params [
	["_type", GUI_TYPE_CUSTOM, [0]],
	["_anchorType", GUI_ANCHOR_CENTER, [0]],
	["_tabNameArray", nil, [[]]]
];

if (dialog) then {closeDialog 2;};

private _dialogHandle = createDialog ["RscDisplayEmpty", false];

// [dialogHandle, anchorType, activeTab, [tab#1 ctrl, ctrl, ctrl, ...],[tab#2 ctrl, ...], ...]
rsssGui_dat_activeDialog = [_dialogHandle, _anchorType, -1, []];

_dialogHandle displayAddEventHandler ["unload", {
	rsssGui_dat_activeDialog = nil;
	[_this # 0] call rsssGuiI_fnc_groupClearDisplay;
	hintSilent "";
}];

if (_type == GUI_TYPE_TABLET) then {
	_ctrlRec = [_dialogHandle, [-0.67, -0.5, 1.34, 1], GUI_COLOR_DEVICE_BG] call rsssGui_fnc_addRectangle;
	_ctrlPic = [_dialogHandle, [-0.905, -0.965], 2, "gui\img\tablet_day.paa"] call rsssGui_fnc_addPicture;
	rsssGui_dat_activeDialog set [2, 3];
};

if !(isNil "_tabNameArray") then {
	[_dialogHandle, _type, _tabNameArray, true] call rsssGuiI_fnc_addTabs;
	[_dialogHandle, 0, true] call rsssGui_fnc_selectTab;
};

_dialogHandle
