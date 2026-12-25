// [markerName, pos2D, range] call cswgEditor_fnc_checkCircleInArea;
// returns: bool true if in area

params[
	["_marker", nil, [""]],
	["_pos2D", nil, [[]], 2],
	["_range", nil, [1]]
];

private _inArea = true;
if !(_pos2D inArea _marker) exitWith {false};
for "_i" from 0 to 315 step 45 do {
	private _propePos = _pos2D getPos [_range, _i];
	if !(_propePos inArea _marker) then {
		_inArea = false;
	};
};

_inArea