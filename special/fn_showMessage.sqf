// [message, type] call rsssSpecial_fnc_showMessage;

params [
	["_message", "", [""]],
	["_type", "info", [""]]
];

private _radioChannel = 0; // ToDo: add a info channel so we can display those too

if (_type isEqualTo "error") then {
	_radioChannel = rsssspecial_dat_errorRadio;
};
switch (_type) do {
	case "error": {_radioChannel = rsssSpecial_dat_errorRadio;};
	case "warning": {_radioChannel = rsssSpecial_dat_warningRadio;};
	case "info": {_radioChannel = rsssSpecial_dat_infoRadio;};
	default {};
};

player customChat [_radioChannel, _message];
