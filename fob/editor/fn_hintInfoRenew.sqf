// [] spawn rsssFobEditor_fnc_hintInfoRenew;

if (!rsssFobEditor_dat_modeActive) exitWith {};

private _playerPos = getPosWorld player;

private _hintInfoString = "Press F10 to open menu.<br/>Name of FOB: " + rsssFobEditor_str_name + "<br/><t color='#10D020'>" + rsssFobEditor_dat_featureText;

{
	_hintInfoString = _hintInfoString + "<br/><t color='#D01010'>Missing core feature: " + _x;
} forEach rsssFobEditor_arr_missingSettings;

["FOB edit mode", _hintInfoString, [1, 1, 1, 1]] call rsssSpecial_fnc_coloredHints;
sleep 1;
[] spawn rsssFobEditor_fnc_hintInfoRenew;
