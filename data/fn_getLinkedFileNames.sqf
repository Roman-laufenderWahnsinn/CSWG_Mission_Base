// [path] call cswgData_fnc_getLinkedFileNames;
// returns: data-array

params[
	["_path", nil, [""]]
];

private _fullPath = "data\"+_path+".sqf";
if !(fileExists _fullPath) exitWith {
	diag_log ("[cswg critical error] cswgData_fnc_getLinkedFileNames: no file found @ <"+_fullPath+">");
	diag_log diag_stacktrace;
};
private _data = call compile preprocessFile _fullPath;

diag_log ("[cswg info] cswgData_fnc_getLinkedFileNames: loading data form file: " + _fullPath);

private _finalData = [];
{
	if !(_x isEqualType "STRING") then {
		continue;
	};
	private _splits = _x splitString "::";
	if (count _splits > 1) then {
		if (_splits # 0 == "file") exitWith {
			_finalData pushBack (_splits # 1);
		};
		diag_log ("[cswg error] cswgData_fnc_getLinkedFileNames: unhandled data type "+_splits # 0);
	};
} forEach _data;

_finalData