// Конвертировано из cly_anticamp.sqs для Arma 3

while {alive player} do {
    private _loop = 0;
    private _camppos = getPosATL player;

    while {true} do {
        sleep 1;
        _loop = _loop + 1;
        
        if (!alive player or CLY_cutscene) exitWith {};
        if (_loop <= 3 and (player distance _camppos) > 5) exitWith {};
        if (_loop > 3 and (player distance _camppos) > 10) exitWith {};
        if (_loop >= 15 and (player distance _camppos) < 10) then {
            player say "vodka1";
            exitWith {};
        };
    };
};
