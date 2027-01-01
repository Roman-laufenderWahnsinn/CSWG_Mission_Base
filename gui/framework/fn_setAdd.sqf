// [display, control, setName] call rsssGui_fnc_setAdd;
#include "..\defines.hpp"

params [
	["_display", nil, [displayNull]],
	["_control", nil, [controlNull, []]],
	["_setName", nil, [""]]
];

if (isNil "rsssGui_dat_controlSets") then {
	rsssGui_dat_controlSets = [];
};

private _noEntryFound = true;

{
	if ((_x # 0) == _setName) exitWith {
		if (_control isEqualType []) then {
			_x append _control;
		} else {
			_x pushBack _control;
		};
		_noEntryFound = false;
	};
} forEach rsssGui_dat_controlSets;

if (_noEntryFound) then {
	private _newArray = [_setName, _display];
	if (_control isEqualType []) then {
		_newArray append _control;
	} else {
		_newArray pushBack _control;
	};
	rsssGui_dat_controlSets pushBack _newArray;
};
