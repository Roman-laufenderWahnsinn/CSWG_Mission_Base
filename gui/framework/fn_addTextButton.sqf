// [parent, position3or4, text, code] call cswgGui_fnc_addTextButton;
// returns: ctrl handle
#include "..\defines.hpp"

params[
	["_parent", nil,[displayNull]],
	["_position", nil, [[]], [3, 4]],
	["_text", "missing", [""]],
	["_code", nil, [{}]]
];

if (count _position == 3) then {
	_position pushBack 0.05;
};

private _ctrlButton = _parent ctrlCreate ["RscButton", -1];

_position pushBack _ctrlButton;
_position call cswgGuiI_fnc_position;

[_parent, _ctrlButton] call cswgGuiI_fnc_registerInSystem;

_ctrlButton ctrlSetText _text;
_ctrlButton ctrlAddEventHandler ["buttonClick", _code];

_ctrlButton