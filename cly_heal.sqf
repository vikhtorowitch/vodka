// Конвертировано из cly_heal.sqs для Arma 3
// Self-healing script. Healing can be interrupted with movement and fire keys.
// Executed by action added in spawn.sqs

private _unit = _this select 0;
private _target = _this select 1;

if (_unit != player or _target != player) exitWith {};

private _weapontype = getNumber (configFile >> "CfgWeapons" >> currentWeapon _unit >> "type");
private _interrupted = false;

if (_weapontype != 2 and _weapontype != 4) then {
    _unit playMove "ainvpknlmstpslaywrfldnon_medic";
};
if (_weapontype == 2) then {
    _unit playMove "ainvpknlmstpsnonwnondnon_medic_1";
};
if (_weapontype == 4) then {
    _unit playMove "ainvpknlmstpsnonwnondnon_medic_2";
};

// CLY_healinterrupt is triggered in cly_keypress.sqs
waitUntil {animationState _unit in ["ainvpknlmstpslaywrfldnon_medic","ainvpknlmstpsnonwnondnon_medic_1","ainvpknlmstpsnonwnondnon_medic_2"]};
waitUntil {!(animationState _unit in ["ainvpknlmstpslaywrfldnon_medic","ainvpknlmstpsnonwnondnon_medic_1","ainvpknlmstpsnonwnondnon_medic_2"]) or CLY_healinterrupt};

if (CLY_healinterrupt) then {
    _interrupted = true;
};

if (!_interrupted) then {
    if (alive _unit) then {
        _unit setDamage 0;
    };
    exitWith {};
};

// Interrupt handling
if (_weapontype != 2 and _weapontype != 4) then {
    _unit switchMove "ainvpknlmstpslaywrfldnon_amovpknlmstpsraswrfldnon";
    _unit playMoveNow "ainvpknlmstpslaywrfldnon_amovpknlmstpsraswrfldnon";
};
if (_weapontype == 2) then {
    _unit switchMove "ainvpknlmstpsnonwnondnon_amovpknlmstpsraswpstdnon";
    _unit playMoveNow "ainvpknlmstpsnonwnondnon_amovpknlmstpsraswpstdnon";
};
if (_weapontype == 4) then {
    _unit switchMove "amovpknlmstpsnonwnondnon_amovpknlmstpsraswlnrdnon";
    _unit playMoveNow "amovpknlmstpsnonwnondnon_amovpknlmstpsraswlnrdnon";
};

exitWith {};
