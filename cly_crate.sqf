// Конвертировано из cly_crate.sqs для Arma 3
// Ammo crate content script
// Put this in a crate's init: [this,0] execVM "cly_crate.sqf"
// The number element chooses which loadout is used for that crate.
// You have to create the alternate loadouts yourself if you have need for them.
//
// You only have to put the weapon classname and the amount you want to add in
// _weaponarray, the magazines will be automatically added using the multiplier at the
// end for each weapon added.
//
// Executed in an ammo crate's init line in the editor

private _crate = _this select 0;
private _number = 0;
if (count _this > 1) then {
    _number = _this select 1;
};

_crate allowDamage false;

switch (_number) do {
    case 0: {
        // Crate 0 loadout
        clearWeaponCargoGlobal _crate;
        clearMagazineCargoGlobal _crate;
        
        _crate addMagazineCargoGlobal ["HandGrenade", 30];
        _crate addMagazineCargoGlobal ["PipeBomb", 5];
        
        private _weaponarray = ["launch_RPG7_F", 10];
        private _ammo = "RPG7_F";
        _crate addWeaponCargoGlobal _weaponarray;
        _crate addMagazineCargoGlobal [_ammo, (_weaponarray select 1) * 6];
    };
    
    case 1: {
        // Crate 1 loadout - customize as needed
    };
    
    case 2: {
        // Crate 2 loadout - customize as needed
    };
    
    case 3: {
        // Crate 3 loadout - customize as needed
    };
};

exitWith {};
