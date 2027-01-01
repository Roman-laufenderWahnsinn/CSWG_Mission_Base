// [parent, position3or4, text, tooltip(opt)] call rsssGui_fnc_addText;
// returns: ctrl handle
#include "..\defines.hpp"

params [
	["_parent", nil, [displayNull]],
	["_position", nil, [[]], [3, 4]],
	["_text", "missing", [""]],
	["_tooltip", nil, [""]]
];

if (count _position == 3) then {
	_position pushBack 0.05;
};

private _ctrlText = _parent ctrlCreate ["RscText", -1];
_ctrlText ctrlSetText _text;
_position pushBack _ctrlText;
_position call rsssGuiI_fnc_position;

[_parent, _ctrlText] call rsssGuiI_fnc_registerInSystem;

if !(isNil "_tooltip") then {
	_ctrlText ctrlSetTooltip _tooltip;
};

_ctrlText
