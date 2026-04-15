// Конвертировано из cly_ehkilled.sqs для Arma 3
// "Killed" eventhandler script (deathcam and kill stat)
// Executed in a unit's "Killed" eventhander set in spawn.sqf

private _victim = _this select 0;
private _killer = _this select 1;
private _range = _killer distance _victim;
private _target = nil;

if (CLY_cutscene) exitWith {};

// Update longest shot just in case "Hit" doesn't activate
// if (_victim == player and _range > (CLY_stat_longest select 0)) then {
//     CLY_stat_longest = [_range, name _killer, name _victim];
//     publicVariable "CLY_stat_longest";
// };

if (_killer == player or _victim != player or CLY_deathcam == 0) exitWith {};

// Modify camera altitude for vehicles
private _camz = CLY_playerheight;
if (CLY_playervehicle != player) then {
    _camz = ((boundingBox CLY_playervehicle select 1) select 2) + 0.2;
};

private _pos = [(getPosATL vehicle _victim select 0), (getPosATL vehicle _victim select 1), (getPosATL vehicle _victim select 2) + _camz];

if (CLY_deathcam == 1) then {
    _target = [(getPosATL vehicle _killer select 0), (getPosATL vehicle _killer select 1), (getPosATL vehicle _killer select 2) + 1];
    if ((getPos vehicle _killer select 2) != (getPosASL vehicle _killer select 2) and (getPos vehicle _killer select 2) + 0.6 > (getPosASL vehicle _killer select 2)) then {
        _target = [(getPosASL vehicle _killer select 0), (getPosASL vehicle _killer select 1), (getPosASL vehicle _killer select 2) + 1];
    };
};

if (CLY_deathcam == 2) then {
    _target = vehicle _killer;
};

if (CLY_deathcam == 3 and alive _killer) then {
    _killer switchCamera "internal";
    titleCut ["","BLACK IN",1];
    exitWith {};
};

if (isNil "_target") then {
    titleCut ["","BLACK IN",1];
    exitWith {};
};

titleCut ["","BLACK IN",1];

private _camera = "Camera" camCreate [0,0,0];
_camera cameraEffect ["internal","back"];
showCinemaBorder false;

_camera camPrepareTarget _target;
_camera camPreparePos _pos;
_camera camPrepareFOV 1;
_camera camCommitPrepared 0;

waitUntil {alive player};

if (CLY_cutscene) exitWith {};

player cameraEffect ["terminate","back"];
if (!isNil "_camera") then {
    camDestroy _camera;
};

exitWith {};
