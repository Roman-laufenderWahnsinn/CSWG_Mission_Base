// [prefabName] call cswgFobEditor_fnc_livePlacingPrefabSystem;

params [
	["_prefabName", nil, [""]]
];
//["loadoutTableBlack","loadout",["Land_PortableDesk_01_black_F",[0,0,0],0]]

private _prefabData = cswgFobEditor_arr_prefabsSystems # (cswgFobEditor_arr_prefabsSystems findIf {_prefabName isEqualTo (_x # 0)});
private _visualObject = (_prefabData # 2) # 0;
private _inFrontOfPlayer = (getPosASL player) getPos [2, getDirVisual player];

openMap false;
closeDialog 1;
["Object in preview mode. LMB click to place.", "info"] call cswgSpecial_fnc_showMessage;

cswgFobEditor_obj_liveVisual = _visualObject createVehicleLocal _inFrontOfPlayer;
cswgFobEditor_bool_liveVisualFine = false;

cswgFobEditor_obj_liveVisual addEventHandler ["EpeContactStart", {
	params ["_object1", "_object2", "_unused1", "_unused2", "_force"];
	if (isNil "_object2") exitWith {};
	if (_force == 0) exitWith {};
	cswgFobEditor_bool_liveVisualFine = false;
}];

[_inFrontOfPlayer] spawn {
	private _lastPos = (_this # 0);
	while {(inputMouse 0) != 1} do {
		cswgFobEditor_obj_liveVisual setDir (getDirVisual player);
		private _playerPosASL = getPosASL player;
		private _inFrontOfPlayer = _playerPosASL getPos [2, getDirVisual player];
		_inFrontOfPlayer set [2, (_playerPosASL # 2) + 0.2];
		cswgFobEditor_obj_liveVisual setPosASL _inFrontOfPlayer;
		if !(_lastPos isEqualTo _inFrontOfPlayer) then {
			cswgFobEditor_bool_liveVisualFine = true;
			_lastPos = _inFrontOfPlayer;
		};
		if (dialog) exitWith {
			cswgFobEditor_bool_liveVisualFine = false;
			["Opened menu, stopped placing of object.", "warning"] call cswgSpecial_fnc_showMessage;
		};
		sleep 0.1;
	};
	private _finalPos = getPosASL cswgFobEditor_obj_liveVisual;
	private _finalDir = getDir cswgFobEditor_obj_liveVisual;
	deleteVehicle cswgFobEditor_obj_liveVisual;
	if !(cswgFobEditor_bool_liveVisualFine) exitWith {
		["Object could not pe placed. Retry please.", "error"] call cswgSpecial_fnc_showMessage;
	};

	if !(_finalPos inArea "fobEditor_centre") exitWith {
		["You tried to place object out of FOB area. Retry please.", "error"] call cswgSpecial_fnc_showMessage;
	};
	systemChat "end of script";
	// ToDo: check for fob area bounding, if fine push it in the prefabs array and place it local (or global?)
	// I should maybe perform a check, where I place the object with the given coordinates and check for
	// how much it moved, especaly vertical (horizontal up to 0.3 should be fine) to catch some bad
	// placements of objects as the collsion fucntion is not perfect
	// to not inflict damage this should still be local
};
