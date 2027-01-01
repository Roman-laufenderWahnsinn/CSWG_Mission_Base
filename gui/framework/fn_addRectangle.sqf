// [parent, position4, color(opt)] call rsssGui_fnc_addRectangle;
// returns: ctrl handle
#include "..\defines.hpp"

params [
	["_parent", nil, [displayNull]],
	["_position", nil, [[]], 4],
	["_color", [1, 0, 1], [[]], [3, 4]]
];

if (count _color == 3) then {
	_color pushBack 1;
};

private _ctrlBox = _parent ctrlCreate ["RscText", -1];

_position pushBack _ctrlBox;
_position call rsssGuiI_fnc_position;

_ctrlBox ctrlSetBackgroundColor _color;
[_parent, _ctrlBox] call rsssGuiI_fnc_registerInSystem;

_ctrlBox
