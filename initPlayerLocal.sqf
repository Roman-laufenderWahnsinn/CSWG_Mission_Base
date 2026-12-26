
waitUntil { not isNull player };

spawn cswgAdminGui_fnc_addKeybind;

//waitUntil{ not isNil "CSWG_FOB_playerSpawn" };
//call cswgFob_fnc_spawnPlayer;

sleep 1;

["testingEnviroment"] call cswgFobEditor_fnc_startEditorMode;
waitUntil {!isNil "cswgspecial_dat_errorRadio"};
cswgspecial_dat_errorRadio radioChannelAdd [player];
cswgspecial_dat_infoRadio radioChannelAdd [player];