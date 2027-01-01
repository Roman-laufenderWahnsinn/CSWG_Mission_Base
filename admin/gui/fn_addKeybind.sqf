// spawn rsssAdminGui_fnc_addKeybind;

waitUntil { !isNull (findDisplay 46) };

// ToDo: change to check for admins only! (and added an event for admin login?)
(findDisplay 46) displayAddEventHandler ["KeyDown", {
	params ["_displayOrControl", "_key", "_shift", "_ctrl", "_alt"];
	// F11
	if (_key isEqualTo 87) then {
		call rsssAdminGui_fnc_openTablet;
		true
	};
}];
