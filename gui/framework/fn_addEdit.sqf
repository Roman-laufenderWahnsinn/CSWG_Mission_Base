// [parent, position3or4, text, tooltip(opt)] call rsssGui_fnc_addEdit;
// returns: ctrl handle
#include "..\defines.hpp"

params [
	["_parent", nil, [displayNull]],
	["_position", nil, [[]], [3, 4]],
	["_text", "", [""]],
	["_tooltip", nil, [""]]
];

if (count _position == 3) then {
	_position pushBack 0.05;
};

private _ctrlEdit = _parent ctrlCreate ["RscEdit", -1];
_ctrlEdit ctrlSetText _text;
_position pushBack _ctrlEdit;
_position call rsssGuiI_fnc_position;

[_parent, _ctrlEdit] call rsssGuiI_fnc_registerInSystem;

if !(isNil "_tooltip") then {
	_ctrlEdit ctrlSetTooltip _tooltip;
};

_ctrlEdit
