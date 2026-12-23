// [ctrlWhoNeedsText, ctrlWithTExt] call cswgGui_fnc_linkCtrls;
#include "..\defines.hpp"

params[
	["_reciver", nil, [controlNull]],
	["_giver", nil, [controlNull]]
];

if (isNil "cswgGui_dat_linkedControls") then {
	cswgGui_dat_linkedControls = [];
};

private _linkCreated = false;
{
	if ((_x # 0) == _reciver) exitWith {
		_x set [1, _giver];
		_linkCreated = true;
	};
} forEach cswgGui_dat_linkedControls;

if !(_linkCreated) then {
	cswgGui_dat_linkedControls pushBack [_reciver, _giver];
};