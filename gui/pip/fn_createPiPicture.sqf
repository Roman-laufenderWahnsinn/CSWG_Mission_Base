// [parent, cameraData, positionXY, size] call cswgPip_fnc_createPiPicture;
// returns: ctrl handle

// hier ist wichtig, das pip wird per screen gestrecht, daher ist es wichtig: textur aspect an screen anpassen und mit "overlap space" arbeiten, wo das pic teils nicht sichtbar versteckt wird

params[
	["_parent", nil,[displayNull]],
	["_cameraData", nil, [[]]],
	["_positionXY", nil, [[]], 2],
	["_size", nil, [0]]
];

private _aspectRatio = (getResolution # 4);
private _string = "#(argb,1024,1024,1)r2t(MyCameraFeed,1)";

// debug working
_cam = "camera" camCreate [0, 0, 0];
_cam cameraEffect ["Internal", "Back", "MyCameraFeed"];
_cam camSetPos (cameraTarget modelToWorld [0, 2, 0]);
_cam camSetTarget cameraTarget;
_cam camCommit 0;

private _ctrlPic = _parent ctrlCreate ["RscPicture", -1]; //kein keep aspect da wir es etwas "umformen" müssen


_positionXY pushBack (_size * _aspectRatio); // hier muss das aspect ratio kicken
_positionXY pushBack _size;
_positionXY pushBack _ctrlPic;
_positionXY call rdsGuiI_fnc_position;


_ctrlPic ctrlSetText _string;
[_parent, _ctrlPic] call rdsGuiI_fnc_registerInSystem;


_ctrlPic