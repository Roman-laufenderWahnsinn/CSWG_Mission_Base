// [display, ctrl] call rsssGuiI_fnc_getPreviousCtrl;
// returns: the ctrl registerd bevore the provided one
#include "..\defines.hpp"

params [
	["_display", nil, [displayNull]],
	["_ctrl", nil, [controlNull]]
];

private _datArray = [_display] call rsssGuiI_fnc_getGuiDatArray;
// [dialogHandle, anchorType, activeTab, [tab#1 ctrl, ctrl, ctrl, ...],[tab#2 ctrl, ...], ...]
private _index = 3;
private _ctrlRes = controlNull;

while {_index < count _datArray} do {
	for "_i" from 1 to (count (_datArray # _index) - 1) do {
		if ((_datArray # _index # _i) == _ctrl) exitWith {
			_ctrlRes = _datArray # _index # (_i - 1);
		};
	};
	_index = _index + 1;
};

_ctrlRes
