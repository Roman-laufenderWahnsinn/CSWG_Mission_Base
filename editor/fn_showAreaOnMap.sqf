// [areaDataArray, color, name, mapInfo(opt)] call cswgEditor_fnc_showAreaOnMap;
// Note: we need the array as parameter in one as the buildup of the data depends stronly on the type

params[
	["_areaDataArray", nil, [[]]],
	["_color", "#(1,0,1,1)", [""]],
	["_name", "", [""]],
	["_mapInfo", nil, [""]],
	["_icon", nil, [""]]
];

if(isNil "cswgEditor_dat_mapMarkersArray") then {
	cswgEditor_dat_mapMarkersArray = [];
};

if ((_areaDataArray # 0) isEqualTo "circle") exitWith {
	if ((count _areaDataArray) != 3) exitWith {
		diag_log ("[cswg error] cswgEditor_fnc_showAreaOnMap: circle area with wrong count: "+(count _areaDataArray));
		diag_log diag_stacktrace;
	};
	private _pos2D = _areaDataArray # 1;
	private _range = _areaDataArray # 2;

	deleteMarkerLocal _name;
	private _markerElement = createMarkerLocal [_name, _pos2D];
	_markerElement setMarkerColorLocal _color;
	_markerElement setMarkerShapeLocal "ELLIPSE";
	_markerElement setMarkerSizeLocal [_range, _range];
	_markerElement setMarkerBrushLocal "DiagGrid";

	if !(isNil "_mapInfo") then {
		[_pos2D, _color, _name, _mapInfo, _icon] call cswgEditor_fnc_addMapInfo;
	};
};

