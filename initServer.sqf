RsssSpecial_dat_errorRadio = radioChannelCreate [[1, 0, 0, 1], "ERROR", "ERROR", [], true];
RsssSpecial_dat_warningRadio = radioChannelCreate [[1, 1, 0, 1], "Warning", "Warning", [], true];
RsssSpecial_dat_infoRadio = radioChannelCreate [[0.1, 0.8, 0.2, 1], "Info", "Info", [], true];
publicVariable "RsssSpecial_dat_errorRadio";
publicVariable "RsssSpecial_dat_warningRadio";
publicVariable "RsssSpecial_dat_infoRadio";

// keep it unitl the prefab editor is created!
["Prefabs", "fobSystems", [["loadoutTableBlack", "loadout", ["Land_PortableDesk_01_black_F", [0, 0, 0], 0]]]] call rsssData_fnc_saveData;
