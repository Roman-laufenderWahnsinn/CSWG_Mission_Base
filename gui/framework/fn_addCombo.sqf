// [parent, position3or4, elementsArray, code] call rsssGui_fnc_addCombo;
// returns: ctrl handle
#include "..\defines.hpp"

params [
	["_parent", nil, [displayNull]],
	["_position", nil, [[]], [3, 4]],
	["_elements", nil, [[]]],
	["_codeOnChange", nil, [{}]]
];

if (count _position == 3) then {
	_position pushBack 0.05;
};

private _ctrlCombo = _parent ctrlCreate ["RscCombo", -1];

_position pushBack _ctrlCombo;
_position call rsssGuiI_fnc_position;

[_parent, _ctrlCombo] call rsssGuiI_fnc_registerInSystem;

if !(isNil "_codeOnChange") then {
	_ctrlCombo ctrlAddEventHandler ["lBSelChanged", _codeOnChange];
};

{
	if (_x isEqualType "STRING") then {
		_ctrlCombo lbAdd _x;
	} else {
		private _id = _ctrlCombo lbAdd (_x # 0);
		_ctrlCombo lbSetPicture [_id, _x # 1];
		if (count _x > 2) then { _ctrlCombo lbSetPictureColor [_id, _x # 2] };
	};
} forEach _elements;

_ctrlCombo lbSetCurSel 0;

_ctrlCombo
