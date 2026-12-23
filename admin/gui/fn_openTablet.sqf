// [] call cswgAdminGui_fnc_openTablet;

#include "..\..\gui\defines.hpp"

private _tablet = [GUI_TYPE_TABLET, GUI_ANCHOR_CENTER, ["Admin panel", "FOB manager", "Player manager", "Scenario editor"]] call cswgGui_fnc_openDialog;

[_tablet, [-0.64, -0.38, 0.4], "Activate Zeus mode", {[player] remoteExec ["cswgAdminGui_fnc_giveZeusToPlayer", 2];}] call cswgGui_fnc_addTextButton;

[_tablet, 1] call cswgGui_fnc_selectTab;
[_tablet, [-0.64, -0.38, 0.4], "Change active FOB to:", {systemchat "WIP"}] call cswgGui_fnc_addTextButton;
private _fobList = ["todo"];
[_tablet, [-0.2, -0.38, 0.4], _fobList, {}] call cswgGui_fnc_addCombo;
[_tablet, [-0.2, -0.30, 0.4], _fobList, {}] call cswgGui_fnc_addCombo;
[_tablet, [-0.64, -0.30, 0.4], "Enter edit mode for FOB:", {systemchat "WIP"}] call cswgGui_fnc_addTextButton;
[_tablet, [-0.64, -0.22, 0.4], "Create new FOB on land", {systemchat "WIP"}] call cswgGui_fnc_addTextButton;
[_tablet, [-0.2, -0.22, 0.4], "enter new fob name"] call cswgGui_fnc_addEdit;

