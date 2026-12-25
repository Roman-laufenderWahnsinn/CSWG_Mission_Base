// [] call cswgFobEditor_fnc_openMenu;
#include "..\..\gui\defines.hpp"

private _tablet = [GUI_TYPE_TABLET, GUI_ANCHOR_CENTER, ["General FOB data", "Prefabs add/remove", "Props add/remove"]] call cswgGui_fnc_openDialog;

[_tablet, [-0.64, -0.38, 0.6], "Name of FOB: "+cswgFobEditor_dat_name] call cswgGui_fnc_addText;
cswgFobEditor_ctrl_canOtherEdit = [_tablet, [-0.64, -0.32, 0.4], "Can other edit FOB?"] call cswgGui_fnc_addCheckBox;
private _button = [_tablet, [-0.64, -0.26, 0.5], "Set up FOB center on my position", {
	private _range = parseNumber ([_this] call cswgGui_fnc_linkGetText);
	if (_range == 0) exitWith {
		systemChat "Range is not a valid number in meters! Area not created."
	};
	private _areaPosPart = (getPos player) select [0, 2];
	cswgFobEditor_dat_areaOfFob = ["circle area", _areaPosPart, _range];
	cswgFobEditor_arr_missingSettings deleteAt (cswgFobEditor_arr_missingSettings find "fob area");
	["needArea", true] call cswgGui_fnc_setEnable;
	[cswgFobEditor_dat_areaOfFob, "#(0,0.5,1,0.5)", "FOB: "+cswgFobEditor_dat_name] call cswgEditor_fnc_showAreaOnMap;
}] call cswgGui_fnc_addTextButton;
private _textHolder = [_tablet, [-0.13, -0.26, 0.2], "meters", "This is the range of the circle in meters."] call cswgGui_fnc_addEdit;
[_button, _textHolder] call cswgGui_fnc_linkCtrls;
private _ctrlNeedArea = [_tablet, [-0.64, -0.20, 0.5], "Set player spawn on my position", {}] call cswgGui_fnc_addTextButton;
[_tablet, _ctrlNeedArea, "needArea"] call cswgGui_fnc_setAdd;
if (cswgFobEditor_arr_missingSettings find "fob area" != -1) then {
	["needArea", false] call cswgGui_fnc_setEnable;
};

[_tablet, 1] call cswgGui_fnc_selectTab;
[_tablet, [-0.64, -0.38, 0.4], "Start placing prefab", {}] call cswgGui_fnc_addTextButton;

[_tablet, 0] call cswgGui_fnc_selectTab;
[_tablet, 1] call cswgGui_fnc_disableTab;
[_tablet, 2] call cswgGui_fnc_disableTab;