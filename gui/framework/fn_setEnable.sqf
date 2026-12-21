// [setName, enableOrDisable] call cswgGui_fnc_setEnable;
#include "..\defines.hpp"

params[
	["_setName", "", [""]],
	["_enable", true, [true]]
];

private "_setArray";
{
	if (_setName == (_x # 0)) exitWith {
		_setArray = _x;
	};
} forEach cswgGui_dat_controlSets;

{
	_x ctrlEnable _enable;
} forEach (_setArray select [2]);
