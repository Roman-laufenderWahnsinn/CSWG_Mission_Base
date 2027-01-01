// [parent, positionXY, size, imageLink] call rsssGui_fnc_addPicture;
// returns: ctrl handle
#include "..\defines.hpp"

params [
	["_parent", nil, [displayNull]],
	["_positionXY", nil, [[]], 2],
	["_size", nil, [0]],
	["_imageLink", nil, [""]]
];

private _ctrlPic = _parent ctrlCreate ["RscPicture", -1]; //RscPictureKeepAspect

_positionXY pushBack _size;
_positionXY pushBack _size;
_positionXY pushBack _ctrlPic;
_positionXY call rsssGuiI_fnc_position;

_ctrlPic ctrlSetText _imageLink;
[_parent, _ctrlPic] call rsssGuiI_fnc_registerInSystem;

_ctrlPic
