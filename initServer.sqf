cswgSpecial_dat_errorRadio = radioChannelCreate [[1, 0, 0, 1], "ERROR", "ERROR", [], true];
cswgSpecial_dat_warningRadio = radioChannelCreate [[1, 1, 0, 1], "Warning", "Warning", [], true];
cswgSpecial_dat_infoRadio = radioChannelCreate [[0.1, 0.8, 0.2, 1], "Info", "Info", [], true];
publicVariable "cswgSpecial_dat_errorRadio";
publicVariable "cswgSpecial_dat_warningRadio";
publicVariable "cswgSpecial_dat_infoRadio";

// keep it unitl the prefab editor is created!
["Prefabs", "fobSystems", [["loadoutTableBlack", "loadout", ["Land_PortableDesk_01_black_F", [0, 0, 0], 0]]]] call cswgData_fnc_saveData;
