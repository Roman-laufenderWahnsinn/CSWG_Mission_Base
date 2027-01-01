// [display, control, groupName] call rsssGuiI_fnc_groupAdd;
#include "..\defines.hpp"

params [
	["_display", nil, [displayNull]],
	["_control", nil, [controlNull]],
	["_grpName", nil, [""]]
];

if (isNil "rsssGui_dat_groupedControls") then {
	rsssGui_dat_groupedControls = [];
};

private _noEntryFound = true;

{
	if ((_x # 0) == _grpName) exitWith {
		_x pushBack _control;
		_noEntryFound = false;
	};
} forEach rsssGui_dat_groupedControls;

if (_noEntryFound) then {
	private _newArray = [_grpName, _display, 0, _control];
	rsssGui_dat_groupedControls pushBack _newArray;
};
