// [title, message, color] call rsssSpecial_fnc_coloredHints;

params [
	["_title", "", [""]],
	["_message", "", ["", []]],
	["_color", [1, 1, 1, 1], [[], ""], [3, 4]]
];
private ["_colorHTML"];
if ((typeName _color) isEqualTo "STRING") then {
	switch (_color) do {
		case "warning": {_colorHTML = "#FF3333"};
		default {_colorHTML = "#FFFFFF";};
	};
} else {
	_colorHTML = _color call BIS_fnc_colorRGBAtoHTML;
};
private _parsedText = "<t size='2.0' color='" + _colorHTML + "'>" + _title + "<br/><t size='1.0' color='" + _colorHTML + "'>" + _message;

hintSilent parseText _parsedText;
