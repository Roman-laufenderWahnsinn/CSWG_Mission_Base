// [_this] execVM "fob\editor\execVM\setFobArea.sqf";

closeDialog 1;

private _range = parseNumber ([_this] call rsssGui_fnc_linkGetText);
if (_range < 50) exitWith {
	["Range is not sufficient! 50 or more needed. Area not created.", "error"] call rsssSpecial_fnc_showMessage;
};

["Click on Map to set FOB area centre.", "info"] call rsssSpecial_fnc_showMessage;
rsssFobEditor_dat_featureText = "Current on map click funtion: setting FOB area centre";
openMap true;

_range onMapSingleClick {
	rsssFobEditor_dat_areaOfFob = ["circle", _pos, _this];
	rsssFobEditor_arr_missingSettings deleteAt (rsssFobEditor_arr_missingSettings find "fob area");
	["needArea", true] call rsssGui_fnc_setEnable;
	[rsssFobEditor_dat_areaOfFob, "#(0,0.5,1,0.4)", "fobEditor_centre", "FOB in editor: " + rsssFobEditor_str_name] call rsssEditor_fnc_showAreaOnMap;

	rsssFobEditor_dat_featureText = "";
	onMapSingleClick "";
	["FOB area set.", "info"] call rsssSpecial_fnc_showMessage;
	// ToDo: check all placed object if they are still in range of the fob area
};
