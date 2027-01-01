// [_targetUnit] remoteExec ["rsssAdminGui_fnc_giveZeusToPlayer", 2];
params ["_targetUnit"];

if (!isServer) exitWith {};

if (!isNull (getAssignedCuratorLogic _targetUnit)) exitWith {};

private _logicGroup = createGroup sideLogic;
// TODO die gruppe lokal auf dem server wiederverwenden
private _curator = _logicGroup createUnit ["ModuleCurator_F", [0, 0, 0], [], 0, "NONE"];

_curator setVariable ["Addons", 3, true];
_curator setVariable ["owner", getPlayerUID _targetUnit, true];

_targetUnit assignCurator _curator;
