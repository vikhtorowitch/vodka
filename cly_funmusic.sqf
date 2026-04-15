// Конвертировано из cly_funmusic.sqs для Arma 3

while {!CLY_cutscene} do {
    waitUntil {damage speaker < 1};
    
    speaker say "funmusic";
    private _starttime = time;
    
    waitUntil {time - _starttime > 11.7 or damage speaker == 1};
};
