// Конвертировано из cly_bodyremoval.sqs для Arma 3
// This is the body removal script to keep the performance playable.
// The removal delay is set in init.sqf and this script is executed in spawn.sqf

if (!isServer) exitWith {};

private _unit = _this select 0;

sleep CLY_bodyremovaltime;
hideBody _unit;
sleep 5;
deleteVehicle _unit;

exitWith {};
