// spawn cswgAdminGui_fnc_addKeybind;


waitUntil { !isNull (findDisplay 46) };

(findDisplay 46) displayAddEventHandler ["KeyDown", {
	params ["_displayOrControl", "_key", "_shift", "_ctrl", "_alt"];
	if (_key isEqualTo 87 && !_shift && !_ctrl && !_alt) then {
		call cswgAdminGui_fnc_openTablet;
		true
	} else {
		false
	};
}];