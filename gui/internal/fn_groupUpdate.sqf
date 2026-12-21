// [_this] call cswgGuiI_fnc_groupUpdate;
// important: should only be attached to controls and not used manualy

#include "..\defines.hpp"

// params depend on ctrl, therfore needs to be dynamic
private _ctrl = _this # 0;

// Checkbox: ["_control", "_checked"]
if (ctrlType _ctrl == GUI_CTRL_TYPE_CHECKBOX && (_this # 1 == GUI_CTRL_CHECKBOX_UNCHECKED)) exitWith {};

private "_groupArray";
{
	if (_ctrl in _x) exitWith {
		_groupArray = _x;
	};
} forEach cswgGui_dat_groupedControls;

{
	if (_x != _ctrl) then {
		switch (ctrlType _x) do {
			case GUI_CTRL_TYPE_CHECKBOX: {
				_x cbSetChecked false;
			};
		};
	};
} forEach (_groupArray select [3]);
