// Конвертировано из intro.sqs для Arma 3
// This is the intro script.
// Executed in init.sqf

if (!CLY_showintro) then {
    // Skip intro
    CLY_cutscene = false;
    if (isServer) then {
        CLY_introtime = 0;
        publicVariable "CLY_introtime";
    };
    sleep 0.1;
    1 fadeSound 1;
    cutText ["","BLACK IN",1];
    exitWith {};
};

CLY_cutscene = true;
CLY_preloadfinished = false;
onPreloadFinished {CLY_preloadfinished = true};

private _camera = "Camera" camCreate [0,0,0];
_camera cameraEffect ["INTERNAL","BACK"];
showCinemaBorder false;
enableRadio false;

// Camera setup
_camera camPrepareTarget [7405.76,108119.84,10883.56];
_camera camPreparePos [3798.91,8778.27,2.94];
_camera camPrepareFOV 0.700;
_camera camCommitPrepared 0;

waitUntil {(preloadCamera (markerPos "respawn_civilian")) and (CLY_preloadfinished or time > 7)};

if (CLY_timelimitreached or CLY_scorelimitreached) exitWith {};

// Music
playMusic "intro";

cutText ["","BLACK IN",1];

sleep 1.8;

// 1:18:02
_camera camPrepareTarget [-8153.75,-49356.62,80749.68];
_camera camPreparePos [3797.91,8842.56,2.71];
_camera camPrepareFOV 0.700;
_camera camCommitPrepared 0;
waitUntil {camCommitted _camera};

titleRsc ["intro1","PLAIN",1];
sleep 3;

// 21:59:57
_camera camPrepareTarget [99053.78,-21427.26,246.91];
_camera camPreparePos [3758.64,8884.97,2.31];
_camera camPrepareFOV 0.204;
_camera camCommitPrepared 0;
waitUntil {camCommitted _camera};

sleep 3;

titleRsc ["intro2","PLAIN",1];

cutText ["","BLACK IN",1];

// 1:21:02
_camera camPrepareTarget [-86556.46,51645.67,-2959.36];
_camera camPreparePos [3815.78,8917.87,3.36];
_camera camPrepareFOV 0.700;
_camera camCommitPrepared 0;
waitUntil {camCommitted _camera};

// 1:21:16
_camera camPrepareTarget [-86556.46,51645.67,-2959.36];
_camera camPreparePos [3801.30,8924.72,3.35];
_camera camPrepareFOV 0.700;
_camera camCommitPrepared 3;
waitUntil {camCommitted _camera};

_camera camCommand "inertia on";

// 1:22:08
_camera camPrepareTarget [46349.35,99417.38,-657.24];
_camera camPreparePos [3801.30,8924.72,3.35];
_camera camPrepareFOV 0.700;
_camera camCommitPrepared 0.5;
waitUntil {camCommitted _camera};

_camera camCommand "inertia off";

// 1:22:26
_camera camPrepareTarget [44073.97,100466.09,-1099.40];
_camera camPreparePos [3808.40,8939.87,3.35];
_camera camPrepareFOV 0.700;
_camera camCommitPrepared 2.6;

sleep 1.5;

1 fadeSound 1;
cutText ["","WHITE OUT",1];

sleep 1;

player cameraEffect ["terminate","back"];
camDestroy _camera;

CLY_cutscene = false;

cutText ["","WHITE IN",1];

exitWith {};
