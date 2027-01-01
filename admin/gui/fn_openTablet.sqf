// [] call rsssAdminGui_fnc_openTablet;

#include "..\..\gui\defines.hpp"

private _tablet = [GUI_TYPE_TABLET, GUI_ANCHOR_CENTER, ["Admin panel", "FOB manager", "Player manager", "Scenario editor"]] call rsssGui_fnc_openDialog;

[_tablet, [-0.64, -0.38, 0.4], "Activate Zeus mode", {[player] remoteExec ["rsssAdminGui_fnc_giveZeusToPlayer", 2];}] call rsssGui_fnc_addTextButton;

[_tablet, 1] call rsssGui_fnc_selectTab;
private _fobList = ["todo"];

private _button = [_tablet, [-0.64, -0.38, 0.4], "Change active FOB to:", {systemchat "WIP"}] call rsssGui_fnc_addTextButton;
private _textHolder = [_tablet, [-0.23, -0.38, 0.4], _fobList, {}] call rsssGui_fnc_addCombo;
[_button, _textHolder] call rsssGui_fnc_linkCtrls;
_button = [_tablet, [-0.64, -0.32, 0.4], "Enter edit mode for FOB:", {
	private _fobName = [_this] call rsssGui_fnc_linkGetText;
	[_fobName] call rsssFobEditor_fnc_startEditorMode;}] call rsssGui_fnc_addTextButton;
_textHolder = [_tablet, [-0.23, -0.32, 0.4], _fobList, {}] call rsssGui_fnc_addCombo;
[_button, _textHolder] call rsssGui_fnc_linkCtrls;
_button = [_tablet, [-0.64, -0.26, 0.4], "Create new FOB on land", {
	private _fobName = [_this] call rsssGui_fnc_linkGetText;
	[_fobName] call rsssFobEditor_fnc_startEditorMode;}] call rsssGui_fnc_addTextButton;
_textHolder = [_tablet, [-0.23, -0.26, 0.4], "enter new fob name"] call rsssGui_fnc_addEdit;
[_button, _textHolder] call rsssGui_fnc_linkCtrls;
