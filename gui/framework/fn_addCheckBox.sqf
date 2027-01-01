// [parent, position3or4, text, codeOnChange(opt), groupName(opt)] call rsssGui_fnc_addCheckBox;
// returns: ctrl handle
#include "..\defines.hpp"

params [
	["_parent", nil, [displayNull]],
	["_position", nil, [[]], [3, 4]],
	["_text", "missing", [""]],
	["_codeOnChange", nil, [{}]],
	["_group", nil, [""]]
];

if (count _position == 3) then {
	_position pushBack 0.05;
};

private _partPosition = +_position;

private _ctrlCheckBox = _parent ctrlCreate ["RscCheckBox", -1];

_partPosition set [2, 0.05];
_partPosition pushBack _ctrlCheckBox;
_partPosition call rsssGuiI_fnc_position;

[_parent, _ctrlCheckBox] call rsssGuiI_fnc_registerInSystem;

_ctrlCheckBox ctrlSetText _text;
_ctrlCheckBox ctrlAddEventHandler ["checkedChanged", {call rsssGuiI_fnc_groupUpdate}];
if !(isNil "_codeOnChange") then {
	_ctrlCheckBox ctrlAddEventHandler ["checkedChanged", _codeOnChange];
};

if !(isNil "_group") then {
	[_parent, _ctrlCheckBox, _group] call rsssGuiI_fnc_groupAdd;
};

_partPosition = +_position;
_partPosition set [0, (_position # 0) + 0.04];
_partPosition set [2, (_position # 2) - 0.05];
private _ctrlTextPart = _parent ctrlCreate ["RscActiveText", -1];
_partPosition pushBack _ctrlTextPart;
_partPosition call rsssGuiI_fnc_position;
[_parent, _ctrlTextPart] call rsssGuiI_fnc_registerInSystem;
_ctrlTextPart ctrlSetText _text;
_ctrlTextPart ctrlSetBackgroundColor [0, 0, 0, 0];
_ctrlTextPart ctrlSetTextColor [1, 1, 1, 1];
_ctrlTextPart ctrlSetActiveColor [1, 1, 1, 1];
private _handleInternalID = [_display] call rsssGuiI_fnc_convertHandle;
private _code = compile format ["
		private _dialogID = %1;
		private _dialog = [_dialogID] call rsssGuiI_fnc_convertHandle;
		private _cbCtrl = ([_dialog, _this # 0] call rsssGuiI_fnc_getPreviousCtrl);
		ctrlSetFocus _cbCtrl;
		_cbCtrl cbSetChecked (!(cbChecked _cbCtrl));
		[_cbCtrl] call rsssGuiI_fnc_groupUpdate", _handleInternalID];
_ctrlTextPart ctrlAddEventHandler ["buttonClick", _code];

[_ctrlCheckBox, _ctrlTextPart]
