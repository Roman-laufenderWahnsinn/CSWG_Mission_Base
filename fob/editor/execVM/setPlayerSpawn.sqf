// [_this] execVM "fob\editor\execVM\setPlayerSpawn.sqf";

closeDialog 1;

private _range = parseNumber ([_this] call cswgGui_fnc_linkGetText);
if ((_range < 1) || (_range > 10)) exitWith {
	["Range is not in a valid range! Spawn not created.", "error"] call cswgSpecial_fnc_showMessage;
};

["Click on Map to set player spawn.", "info"] call cswgSpecial_fnc_showMessage;
cswgFobEditor_dat_featureText = "Current on map click funtion: setting player spawn";
openMap true;

_range onMapSingleClick {
	cswgFobEditor_dat_playerSpawn = ["player spawn", _pos, _this];

	private _area = [cswgFobEditor_dat_playerSpawn # 1, _this] call cswgEditor_fnc_createCircleArea;
	[_area, "#(0,1,0,0.4)", "fobEditor_playerSpawn", "player spawn", "loc_meet"] call cswgEditor_fnc_showAreaOnMap;
	if !(["fobEditor_playerSpawn", "fobEditor_centre"] call cswgEditor_fnc_checkAreaIsInArea) exitWith {
		["Spawn area is not in fob area, spawn area needs to be fully in fob area.", "error"] call cswgSpecial_fnc_showMessage;
		cswgFobEditor_dat_playerSpawn = nil;
	};
	cswgFobEditor_arr_missingSettings deleteAt (cswgFobEditor_arr_missingSettings find "player spawn");
	cswgFobEditor_dat_featureText = "";
	onMapSingleClick "";
	["Player spawn set.", "info"] call cswgSpecial_fnc_showMessage;
};
