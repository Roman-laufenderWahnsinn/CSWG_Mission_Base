// [pos2D, range] call rsssEditor_fnc_createCircleArea;
// returns: areaData of circle

params [
	["_pos2D", nil, [[]], [2, 3]],
	["_range", nil, [0]]
];

if (count _pos2D == 3) then {
	_pos2D deleteAt 2;
};

private _circleArea = ["circle", _pos2D, _range];

_circleArea
