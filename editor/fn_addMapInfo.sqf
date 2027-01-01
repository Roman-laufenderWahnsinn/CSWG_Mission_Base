// [pos2D, color, name, mapInfo, alternateIcon(opt)] call rsssEditor_fnc_addMapInfo;

params [
	["_pos2D", nil, [[]]],
	["_color", "#(1,0,1,1)", [""]],
	["_name", "", [""]],
	["_mapInfo", nil, [""]],
	["_icon", nil, [""]]
];

_name = _name + "_mapInfo";
private _colorSplit = _color splitString ",";
_colorSplit set [3, "1)"];
_color = _colorSplit joinString ",";
deleteMarkerLocal _name;
private _markerMapText = createMarkerLocal [_name, _pos2D];
_markerMapText setMarkerColorLocal _color;
_markerMapText setMarkerShapeLocal "ICON";
if (isNil "_icon") then {
	_markerMapText setMarkerTypeLocal "mil_dot_noShadow";
} else {
	_markerMapText setMarkerTypeLocal _icon;
};
_markerMapText setMarkerTextLocal _mapInfo;
_markerMapText setMarkerDrawPriority 0.5;
