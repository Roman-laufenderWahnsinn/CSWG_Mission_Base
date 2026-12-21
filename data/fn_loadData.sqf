// [path] call cswgData_fnc_loadData;
// returns: data-array

params[
	["_path", nil, [""]]
];

private _pathParts = _path splitString "\"; 
_pathParts deleteAt (count _pathParts - 1);
private _pathFolder = _pathParts joinString "\";
private _fullPath = "data\"+_path+".sqf";
if !(fileExists _fullPath) exitWith {
	diag_log ("[cswg critical error] cswgData_fnc_loadData: no file found @ <"+_fullPath+">");
	diag_log diag_stacktrace;
};
private _data = call compile preprocessFile _fullPath;

diag_log ("[cswg info] cswgData_fnc_loadData: loading data form file: " + _fullPath);

private _finalData = [];
{
	if !(_x isEqualType "STRING") then {
		_finalData append [_x];
		continue;
	};
	private _splits = _x splitString "::";
	if (count _splits > 1) then {
		if (_splits # 0 == "file") exitWith {
			_finalData append ([_pathFolder+"\"+_splits # 1] call cswgData_fnc_loadData);
		};
		diag_log ("[cswg error] cswgData_fnc_loadData: unhandled data type "+_splits # 0);
	} else {
		_finalData append _splits;
	};
} forEach _data;

_finalData