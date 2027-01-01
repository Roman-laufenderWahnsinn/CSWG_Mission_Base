// [whatToConvert] call rsssGuiI_fnc_convertHandle;
// returns: handle or string, the opposite of given
#include "..\defines.hpp"

params [
	["_toBeConverted", nil, [0, displayNull]]
];

private _convertedResult = nil;

switch (typeName _toBeConverted) do {
	case "DISPLAY": {
		if (_toBeConverted == (rsssGui_dat_activeDialog # 0)) then {
			_convertedResult = -1;
		} else {
			// huds
		};
	};
	case "SCALAR": {
		if (_toBeConverted == -1) then {
			_convertedResult = rsssGui_dat_activeDialog # 0;
		} else {
			// huds
		};
	};
	default {
		systemChat "ERROR: missing type in handle converter";
	};
};

_convertedResult
