// [parent, position3or4, text, code, tooltip(opt)] call rsssGui_fnc_addTextButton;
// returns: ctrl handle
#include "..\defines.hpp"

params [
	["_parent", nil, [displayNull]],
	["_position", nil, [[]], [3, 4]],
	["_text", "missing", [""]],
	["_code", nil, [{}]],
	["_tooltip", nil, [""]]
];

if (count _position == 3) then {
	_position pushBack 0.05;
};

private _ctrlButton = _parent ctrlCreate ["RscButton", -1];

_position pushBack _ctrlButton;
_position call rsssGuiI_fnc_position;

[_parent, _ctrlButton] call rsssGuiI_fnc_registerInSystem;

_ctrlButton ctrlSetText _text;
_ctrlButton ctrlAddEventHandler ["buttonClick", _code];

if !(isNil "_tooltip") then {
	_ctrlButton ctrlSetTooltip _tooltip;
};

_ctrlButton
