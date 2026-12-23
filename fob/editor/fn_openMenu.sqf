// [] call cswgFobEditor_fnc_openMenu;
#include "..\..\gui\defines.hpp"

private _tablet = [GUI_TYPE_TABLET, GUI_ANCHOR_CENTER, ["General FOB data", "Prefabs add/remove", "Props add/remove"]] call cswgGui_fnc_openDialog;

[_tablet, [-0.64, -0.38, 0.6], "Name of FOB: "+cswgFobEditor_dat_name] call cswgGui_fnc_addText;
cswgFobEditor_ctrl_canOtherEdit = [_tablet, [-0.64, -0.32, 0.4], "Can other edit FOB?"] call cswgGui_fnc_addCheckBox;


[_tablet, 1] call cswgGui_fnc_selectTab;
[_tablet, [-0.64, -0.38, 0.4], "Start placing prefab", {}] call cswgGui_fnc_addTextButton;

[_tablet, 0] call cswgGui_fnc_selectTab;
[_tablet, 1] call cswgGui_fnc_disableTab;
[_tablet, 2] call cswgGui_fnc_disableTab;