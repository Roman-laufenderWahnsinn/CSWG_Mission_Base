// [position3D, direction, pictureCtrl] call cswgPip_fnc_createCamera;

_cam = "camera" camCreate [0, 0, 0];
_cam cameraEffect ["Internal", "Back", "MyCameraFeed"];
_cam camSetPos (player modelToWorld [0, 3, 1.5]);
_cam camCommit 0;
