// [display] call cswgGuiI_fnc_groupClearDisplay;
#include "..\defines.hpp"

params[
	["_display", nil, [displayNull]]
];

//[[_grpName, _display, 0, _control],[_grpName, _display, 0, _control],[_grpName, _display, 0, _control]]

private _index = 0;
while { _index < count cswgGui_dat_groupedControls } do
{
	if ((cswgGui_dat_groupedControls select _index) # 1 == _display) then {
		cswgGui_dat_groupedControls deleteAt _index;
	}else{
		_index = _index + 1;
	};
};