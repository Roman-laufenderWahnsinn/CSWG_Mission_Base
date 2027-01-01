// [parent, position4, elementsArray, code] call rsssGui_fnc_addListBox;
// returns: ctrl handle
#include "..\defines.hpp"

params [
	["_parent", nil, [displayNull]],
	["_position", nil, [[]], [4]],
	["_elements", nil, [[]]],
	["_codeOnChange", nil, [{}]]
];

private _ctrlListBox = _parent ctrlCreate ["RscListBox", -1];

_position pushBack _ctrlListBox;
_position call rsssGuiI_fnc_position;

[_parent, _ctrlListBox] call rsssGuiI_fnc_registerInSystem;

if !(isNil "_codeOnChange") then {
	_ctrlListBox ctrlAddEventHandler ["lBSelChanged", _codeOnChange];
};

{
	if (_x isEqualType "STRING") then {
		_ctrlListBox lbAdd _x;
	} else {
		private _id = _ctrlListBox lbAdd (_x # 0);
		_ctrlListBox lbSetPicture [_id, _x # 1];
		if (count _x > 2) then { _ctrlListBox lbSetPictureColor [_id, _x # 2] };
	};
} forEach _elements;

_ctrlListBox
