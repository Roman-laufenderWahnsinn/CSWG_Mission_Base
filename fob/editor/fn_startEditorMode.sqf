// [fobName] call cswgFobEditor_fnc_startEditorMode;

params [
	["_newFobName", "", [""]]
];

// TODO: loading of FOB (currently creating new FOB always)

if (!(isNil "cswgFobEditor_dat_modeActive") and {cswgFobEditor_dat_modeActive}) exitWith {
	["FOB edit mode already open, close current to start new!", "error"] call cswgSpecial_fnc_showMessage;
};

if (8 > count _newFobName) exitWith {
	["Error: name of FOB", "Name is to short! At least 8 letters need to be given.", "warning"] call cswgSpecial_fnc_coloredHints;
};

private _illegalLetters = false; //97(a) 122(z) 65(A) 90(Z)
private _illegalLetterUsed = "";
{
	if !((_x < 123 && _x > 96) || (_x < 91 && _x > 64)) exitWith {
		_illegalLetterUsed = toString [_x];
		_illegalLetters = true;
	};
} forEach toArray _newFobName;

if (_illegalLetters) exitWith {
	if (_illegalLetterUsed isEqualTo " ") then {
		["Error: name of FOB", "No space allowed in the name of the FOB.", "warning"] call cswgSpecial_fnc_coloredHints;
	} else {
		["Error: name of FOB", "Illegal letter used in name: ->" + _illegalLetterUsed + "<-", "warning"] call cswgSpecial_fnc_coloredHints;
	};
};

closeDialog 1;

cswgFobEditor_str_name = _newFobName;
cswgFobEditor_dat_modeActive = true;
cswgFobEditor_dat_featureText = "";
cswgFobEditor_arr_missingSettings = ["fob area", "player spawn", "loadout table"];
cswgFobEditor_arr_prefabsSystems = ["Prefabs", "fobSystems"] call cswgData_fnc_getData;

(findDisplay 46) displayAddEventHandler ["KeyDown", {
	params ["_displayOrControl", "_key", "_shift", "_ctrl", "_alt"];
	// F10
	if (_key isEqualTo 68) then {
		call cswgFobEditor_fnc_openMenu;
		true
	};
}];

[] spawn cswgFobEditor_fnc_hintInfoRenew;
