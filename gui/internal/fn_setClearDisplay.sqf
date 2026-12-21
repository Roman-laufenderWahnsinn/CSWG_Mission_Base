// [display] call cswgGuiI_fnc_setClearDisplay;
#include "..\defines.hpp"

params[
	["_display", nil, [displayNull]]
];

//[[_setName, _display, 0, _control],[_setName, _display, 0, _control],[_setName, _display, 0, _control]]

private _index = 0;
while { _index < count cswgGui_dat_controlSets } do
{
	if ((cswgGui_dat_controlSets select _index) # 1 == _display) then {
		cswgGui_dat_controlSets deleteAt _index;
	}else{
		_index = _index + 1;
	};
};