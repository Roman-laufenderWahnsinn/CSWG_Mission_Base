// [parent, position3or4, text] call cswgGui_fnc_addEdit;
// returns: ctrl handle
#include "..\defines.hpp"

params[
	["_parent", nil,[displayNull]],
	["_position", nil, [[]], [3, 4]],
	["_text", "", [""]],
	["_group", nil, [""]]
];

if (count _position == 3) then {
	_position pushBack 0.05;
};

private _ctrlEdit = _parent ctrlCreate ["RscEdit", -1];
_ctrlEdit ctrlSetText _text;
_position pushBack _ctrlEdit;
_position call cswgGuiI_fnc_position;

[_parent, _ctrlEdit] call cswgGuiI_fnc_registerInSystem;

_ctrlEdit