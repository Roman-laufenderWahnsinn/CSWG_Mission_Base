// [] spawn cswgFobEditor_fnc_hintInfoRenew;

if (!cswgFobEditor_dat_modeActive) exitWith {};

private _playerPos = getPosWorld player;

private _hintInfoString = "Press F10 to open menu.<br/>Name of FOB: "+cswgFobEditor_str_name+"<br/><t color='#10D020'>Current on map click funtion: "+cswgFobEditor_dat_onMapClickFeature;

{
	_hintInfoString = _hintInfoString + "<br/><t color='#D01010'>Missing core feature: "+_x;
} forEach cswgFobEditor_arr_missingSettings;

["FOB edit mode", _hintInfoString, [1, 1, 1, 1]] call cswgSpecial_fnc_coloredHints;
sleep 1;
[] spawn cswgFobEditor_fnc_hintInfoRenew;