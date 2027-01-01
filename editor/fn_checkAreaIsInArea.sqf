// [_innerMarker, _outerMarker] call rsssEditor_fnc_checkAreaIsInArea;
// returns: true if area fully in second area

params [
	["_inner", nil, [""]],
	["_outer", nil, [""]]
];

private _innerPos = markerPos _inner;
private _outerPos = markerPos _outer;
private _innerShape = markerShape _inner;
private _outerShape = markerShape _outer;
private _innerSize = markerSize _inner;
private _outerSize = markerSize _outer;

if (_innerShape isEqualTo "ELLIPSE" && {(_innerSize # 0) == (_innerSize # 1)}) then {
	_innerShape = "CIRCLE";
	_innerSize = _innerSize # 0;
};

if (_outerShape isEqualTo "ELLIPSE" && {(_outerSize # 0) == (_outerSize # 1)}) then {
	_outerShape = "CIRCLE";
	_outerSize = _outerSize # 0;
};

if (_outerShape isEqualTo "CIRCLE" && {_innerShape isEqualTo "CIRCLE"}) exitWith {
	private _return = false;
	private _distance = _innerPos distance2D _outerPos;
	if ((_distance + _innerSize) <= _outerSize) then {
		_return = true;
	};
	_return
};

diag_log "[rsss critical error] rsssEditor_fnc_checkAreaIsInArea not defined shape reached";
diag_log format ["inner: %1 %2 %3", _inner, _innerShape, _innerSize];
diag_log format ["outer: %1 %2 %3", _outer, _outerShape, _outerSize];
