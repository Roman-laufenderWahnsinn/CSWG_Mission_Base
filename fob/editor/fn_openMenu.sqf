// [] call rsssFobEditor_fnc_openMenu;
#include "..\..\gui\defines.hpp"

private _tablet = [GUI_TYPE_TABLET, GUI_ANCHOR_CENTER, ["General FOB data", "Prefabs add/remove", "Props add/remove"]] call rsssGui_fnc_openDialog;

[_tablet, [-0.64, -0.38, 0.6], "Name of FOB: " + rsssFobEditor_str_name] call rsssGui_fnc_addText;
rsssFobEditor_ctrl_canOtherEdit = [_tablet, [-0.64, -0.32, 0.4], "Can other edit FOB?"] call rsssGui_fnc_addCheckBox;
private _button = [_tablet, [-0.64, -0.26, 0.5], "Set up FOB center (opens map)", {
	_this execVM "fob\editor\execVM\setFobArea.sqf";
}] call rsssGui_fnc_addTextButton;
private _meters = "meters";
if !(isNil "rsssFobEditor_dat_areaOfFob") then {
	_meters = str (rsssFobEditor_dat_areaOfFob # 2);
};
private _textHolder = [_tablet, [-0.13, -0.26, 0.2], _meters, "This is the range of the circle in meters. 50+"] call rsssGui_fnc_addEdit;
[_button, _textHolder] call rsssGui_fnc_linkCtrls;
private _button = [_tablet, [-0.64, -0.20, 0.5], "Set player spawn (opens map)", {
	_this execVM "fob\editor\execVM\setPlayerSpawn.sqf";
}] call rsssGui_fnc_addTextButton;
private _meters = "meters";
if !(isNil "rsssFobEditor_dat_playerSpawn") then {
	_meters = str (rsssFobEditor_dat_playerSpawn # 2);
};
_textHolder = [_tablet, [-0.13, -0.20, 0.2], _meters, "Range of spawn. Should be around 5-10."] call rsssGui_fnc_addEdit;
[_tablet, _button, "needArea"] call rsssGui_fnc_setAdd;
[_tablet, _textHolder, "needArea"] call rsssGui_fnc_setAdd;
[_button, _textHolder] call rsssGui_fnc_linkCtrls;

_button = [_tablet, [-0.64, 0.40, 0.4], "Save FOB and exit editor", {}, "Note: This pushes the FOB data to the server."] call rsssGui_fnc_addTextButton;
_button ctrlEnable false;

[_tablet, 1] call rsssGui_fnc_selectTab;
private _allPrefabNames = [];
{_allPrefabNames pushBack (_x # 0);} forEach rsssFobEditor_arr_prefabsSystems;
_button = [_tablet, [-0.64, -0.38, 0.3], "place selected prefab", {
	[([_this] call rsssGui_fnc_linkGetText)] call rsssFobEditor_fnc_livePlacingPrefabSystem;
}] call rsssGui_fnc_addTextButton;
_textHolder = [_tablet, [-0.33, -0.38, 0.4], _allPrefabNames, {}] call rsssGui_fnc_addCombo;
[_button, _textHolder] call rsssGui_fnc_linkCtrls;

[_tablet, 0] call rsssGui_fnc_selectTab;
if (rsssFobEditor_arr_missingSettings find "fob area" != -1) then {
	["needArea", false] call rsssGui_fnc_setEnable;
	[_tablet, 1] call rsssGui_fnc_disableTab;
	[_tablet, 2] call rsssGui_fnc_disableTab;
};
