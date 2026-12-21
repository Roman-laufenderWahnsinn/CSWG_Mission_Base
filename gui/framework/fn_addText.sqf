// [parent, position3or4, text] call cswgGui_fnc_addText;
// returns: ctrl handle
#include "..\defines.hpp"

params[
	["_parent", nil,[displayNull]],
	["_position", nil, [[]], [3, 4]],
	["_text", "missing", [""]],
	["_group", nil, [""]]
];

if (count _position == 3) then {
	_position pushBack 0.05;
};

private _ctrlText = _parent ctrlCreate ["RscText", -1];
_ctrlText ctrlSetText _text;
_position pushBack _ctrlText;
_position call cswgGuiI_fnc_position;

[_parent, _ctrlText] call cswgGuiI_fnc_registerInSystem;

_ctrlText