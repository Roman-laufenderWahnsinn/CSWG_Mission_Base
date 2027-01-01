// [_thisOfCtrl] call rsssGui_fnc_linkGetText;
// returns: text of linked ctrl
#include "..\defines.hpp"

private _ctrl = _this # 0 # 0;
private _text = "";
{
	if ((_x # 0) == _ctrl) exitWith {
		_text = ctrlText (_x # 1);
		if (_text isEqualTo "") then {
			private _index = lbCurSel (_x # 1);
			_text = (_x # 1) lbText _index;
		};
	};
} forEach rsssGui_dat_linkedControls;

_text
