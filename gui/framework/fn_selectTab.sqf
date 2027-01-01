// [display, tabID, resetAll(opt)] call rsssGui_fnc_selectTab;
#include "..\defines.hpp"

params [
	["_display", nil, [displayNull]],
	["_tab", -1, [0]],
	["_resetAll", false, [true]]
];

private _datArray = [_display] call rsssGuiI_fnc_getGuiDatArray;

if (_resetAll) then {
	for [{ _i = 3 }, { _i < (count _datArray) }, { _i = _i + 1 }] do {
		private _ctrlArray = (_datArray # _i) select [1];
		{
			_x ctrlShow false;
		} forEach _ctrlArray;
	};
} else {
	private _ctrlArray = (_datArray # (GUI_TABS_ARRAY_OFFSET + _datArray # 2)) select [1];
	{
		_x ctrlShow false;
	} forEach _ctrlArray;
};
_datArray set [2, _tab];
private _ctrlArray = (_datArray # (GUI_TABS_ARRAY_OFFSET + _datArray # 2)) select [1];
{
	_x ctrlShow true;
} forEach _ctrlArray;
