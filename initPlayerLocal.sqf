waitUntil { not isNull player };

spawn cswgAdminGui_fnc_addKeybind;

//waitUntil{ not isNil "CSWG_FOB_playerSpawn" };
//call cswgFob_fnc_spawnPlayer;

sleep 1;

["testingEnviroment"] call cswgFobEditor_fnc_startEditorMode;
waitUntil {!isNil "cswgSpecial_dat_errorRadio"};
cswgSpecial_dat_errorRadio radioChannelAdd [player];
cswgSpecial_dat_warningRadio radioChannelAdd [player];
cswgSpecial_dat_infoRadio radioChannelAdd [player];
