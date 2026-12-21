// [] call cswgFob_fnc_spawnPlayer;


private _pos = CSWG_FOB_playerSpawn # 1;
private _dir = random 360;

private _oldBody = player;
private _playerFace = face player;
private _playerGroup = group player;
private _newBody = _playerGroup createUnit ["B_Survivor_F", [_pos # 0, _pos # 1, 0], [], 10, "NONE"];
_newBody setFace _playerFace;
_newBody setSpeaker "ace_novoice";
selectPlayer _newBody;
unassignTeam _oldBody;
deleteVehicle _oldBody;

player setDir _dir;

//ToDo add loadout loading