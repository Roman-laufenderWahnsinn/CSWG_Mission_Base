waitUntil { not isNull player };

spawn rsssAdminGui_fnc_addKeybind;

//waitUntil{ not isNil "RSSS_FOB_playerSpawn" };
//call rsssFob_fnc_spawnPlayer;

sleep 1;

["testingEnviroment"] call rsssFobEditor_fnc_startEditorMode;
waitUntil {!isNil "RsssSpecial_dat_errorRadio"};
RsssSpecial_dat_errorRadio radioChannelAdd [player];
RsssSpecial_dat_warningRadio radioChannelAdd [player];
RsssSpecial_dat_infoRadio radioChannelAdd [player];
