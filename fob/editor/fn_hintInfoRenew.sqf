// [] spawn cswgFobEditor_fnc_hintInfoRenew;

if (!cswgFobEditor_dat_modeActive) exitWith {};

private _playerPos = getPosWorld player;
hintSilent ("You are in FOB editor mode.\n
	Press F10 to open menu.\n
	Name of FOB: "+cswgFobEditor_dat_name+"\n
	Your position on map: "+str _playerPos);
sleep 1;
[] spawn cswgFobEditor_fnc_hintInfoRenew;