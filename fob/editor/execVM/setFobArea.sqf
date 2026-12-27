// [_this] execVM "fob\editor\execVM\setFobArea.sqf";

closeDialog 1;

private _range = parseNumber ([_this] call cswgGui_fnc_linkGetText);
if (_range < 50) exitWith {
	["Range is not sufficient! 50 or more needed. Area not created.", "error"] call cswgSpecial_fnc_showMessage;
};

["Click on Map to set FOB area centre.", "info"] call cswgSpecial_fnc_showMessage;
cswgFobEditor_dat_featureText = "Current on map click funtion: setting FOB area centre";
openMap true;

_range onMapSingleClick {
	cswgFobEditor_dat_areaOfFob = ["circle", _pos, _this];
	cswgFobEditor_arr_missingSettings deleteAt (cswgFobEditor_arr_missingSettings find "fob area");
	["needArea", true] call cswgGui_fnc_setEnable;
	[cswgFobEditor_dat_areaOfFob, "#(0,0.5,1,0.4)", "fobEditor_centre", "FOB in editor: " + cswgFobEditor_str_name] call cswgEditor_fnc_showAreaOnMap;

	cswgFobEditor_dat_featureText = "";
	onMapSingleClick "";
	["FOB area set.", "info"] call cswgSpecial_fnc_showMessage;
	// ToDo: check all placed object if they are still in range of the fob area
};
