// [xPos, yPos, width, height, ctrl] call rsssGuiI_fnc_position;
#include "..\defines.hpp"

params [
	["_xPos", 0, [0]],
	["_yPos", 0, [0]],
	["_width", 0, [0]],
	["_height", 0, [0]],
	["_ctrl", nil, [controlNull]]
];

private _sidedAnchor = ([ctrlParent _ctrl] call rsssGuiI_fnc_getGuiDatArray) # 1;

#define KEEP_ASPECT_FACTOR 0.75
#define CENTER 0.5

private _shiftInX = CENTER;
if (_sidedAnchor != GUI_ANCHOR_CENTER) then {
	private _shiftFactor = (safeZoneW - safeZoneH * KEEP_ASPECT_FACTOR) / 2;
	switch (_sidedAnchor) do {
		case (GUI_ANCHOR_LEFT): { _shiftInX = CENTER - _shiftFactor };
		case (GUI_ANCHOR_RIGHT): { _shiftInX = CENTER + _shiftFactor };
		default {};
	};
};

_yPos = safezoneY + ((_yPos + 1) / 2 * safeZoneH);
_height = _height / 2 * safezoneH;
_xPos = _xPos / 2 * safeZoneH * KEEP_ASPECT_FACTOR + _shiftInX;
_width = _width / 2 * safeZoneH * KEEP_ASPECT_FACTOR;

_ctrl ctrlSetPosition [_xPos, _yPos, _width, _height];
_ctrl ctrlCommit 0;
