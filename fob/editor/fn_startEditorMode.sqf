// [fobName] call cswgFobEditor_fnc_startEditorMode;

params[
	["_newFobName", "", [""]]
];

if (8 > count _newFobName) exitWith {
	hint "New FOB name error:\nName is to short! At least 8 letters need to be given.";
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
		hint "New FOB name error:\nNo space allowed in the name of the FOB.";
	}else{
		hint ("New FOB name error:\nIllegal letter used in name: ->"+_illegalLetterUsed+"<-");
	};
};

systemChat _newFobName;