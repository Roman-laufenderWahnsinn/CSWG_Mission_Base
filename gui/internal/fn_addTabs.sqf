// [display, tabType, tabNameArray, addActiveTabMarkers(opt)] call rsssGuiI_fnc_addTabs;
#include "..\defines.hpp"

params [
	["_display", nil, [displayNull]],
	["_type", 0, [0]],
	["_nameArray", nil, [[]]],
	["_activeMarkers", false, [true]]
];

private _spaceWidth = GUI_DEFAULT_TABS_SPACE;
private ["_tabsWidth", "_tabsX", "_tabsY", "_markersOffset"];

switch (_type) do {
	case GUI_TYPE_TABLET: {
		_tabsWidth = GUI_TABLET_TABS_WIDTH;
		_tabsX = GUI_TABLET_TABS_START;
		_tabsY = GUI_TABLET_TABS_Y;
		_markersOffset = GUI_TABLET_TABS_MARKER_OFFS;
	};
};

private _spacePerElement = (_tabsWidth - (((count _nameArray) - 1) * _spaceWidth)) / (count _nameArray);
private _datArray = [_display] call rsssGuiI_fnc_getGuiDatArray;

_index = 0;
{
	_datArray set [2, _index];
	private _position = [_tabsX + ((_index) * (_spacePerElement + _spaceWidth)), _tabsY, _spacePerElement];
	private _handleInternalID = [_display] call rsssGuiI_fnc_convertHandle;
	private _code = compile format ["
		private _index = %1;
		private _dialogID = %2;
		private _dialog = [_dialogID] call rsssGuiI_fnc_convertHandle;
		[_dialog, _index] call rsssGui_fnc_selectTab;
		", _index, _handleInternalID];
	[_display, _position, _x, _code] call rsssGui_fnc_addTextButton;
	if (_activeMarkers) then {
		_position = [_tabsX + ((_index) * (_spacePerElement + _spaceWidth)), _tabsY + _markersOffset, _spacePerElement, GUI_DEFAULT_TABS_MARKER_H];
		private _color = [(profilenamespace getvariable ['GUI_BCG_RGB_R', 0.13]), (profilenamespace getvariable ['GUI_BCG_RGB_G', 0.54]), (profilenamespace getvariable ['GUI_BCG_RGB_B', 0.21]), 1];
		[_display, _position, _color] call rsssGui_fnc_addRectangle;
	};
	_index = _index + 1;
} forEach _nameArray;
