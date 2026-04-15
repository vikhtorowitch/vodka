//CLY DM Template for easy and fun deathmatch creation
//
//This is the spawn script. It takes care of the player's weapon loadout and features
//that require constant updating.
//
//Executed in init.sqf
/////////////////////////////////////////////////////////////////////////////////////////

//Decrease server load by not running this script if host is dedicated
if (isDedicated) exitWith {};

//Define the weapon or weapon pool used in the deathmatch
if (CLY_weaponparam<10) then {CLY_weaponparam=CLY_weaponarrays select CLY_weaponparam}; 
if (CLY_weaponparam>=10) then {CLY_weaponparam=CLY_parampool select (CLY_weaponparam-10)};

//Add 0 hand grenades if feature is turned off.
if (!CLY_handgrenades) then {CLY_handgrenadesadded=0};

//Start script only after intro
waitUntil {!CLY_cutscene};

//Spawn related procedures
_unit=player;
_startdir=direction _unit;
_unit setVelocity [0,0,0];

//Use the lower line if you need to place units on top of buildings
_unit setPosATL [getPos _unit select 0,getPos _unit select 1,0];
//_unit setPosATL [getPos _unit select 0,getPos _unit select 1,(getPosATL _unit select 2)-(getPos _unit select 2)];

//Add event handlers (they stay after death)
_unit addEventHandler ["Fired",{_this call CLY_boostscript}];
_unit addEventHandler ["Killed",{_this spawn cly_ehkilled_fnc}];

while {alive player} do {
    _unit=player;
    _grp=group _unit;
    
    removeAllWeapons _unit;
    _unit addRating -1000000000;
    _unit setCaptive true;
    _unit setDamage 0;
    
    //Respawn direction
    _nearestman=nil;
    _distance=1000000;
    if (CLY_respawndir==2) then {
        {
            if (alive _x and _x!=_unit and _x distance _unit<_distance) then {
                _nearestman=_x;
                _distance=_x distance _unit
            }
        } forEach playableUnits;
    };
    if (!isNil "_nearestman") then {_unit setDir ((getPos _unit select 0)-(getPos _nearestman select 0)) atan2 ((getPos _unit select 1)-(getPos _nearestman select 1))+180+random 90-45};
    if (CLY_respawndir==1 or (CLY_respawndir==2 and isNil "_nearestman")) then {_unit setDir _startdir};
    
    //Disables conversation AND quick command
    _unit disableConversation true;
    
    CLY_healinterrupt=false;
    CLY_playerheight=CLY_standheight;
    
    
    
    //---Weapon load script---
    //Primary weapon
    _gun=CLY_weaponparam;
    if (typeName CLY_weaponparam=="ARRAY") then {_gun=CLY_weaponparam select (floor (random count CLY_weaponparam))};
    _muzzles=getArray (configFile/"CfgWeapons"/_gun/"muzzles");
    _weapontype=getNumber (configFile/"CfgWeapons"/_gun/"type");
    
    //Primary magazine
    _mag=getArray (configFile/"CfgWeapons"/_gun/"magazines") select 0;
    if (_gun in CLY_altmagweaponarray) then {_mag=CLY_altmagarray select (CLY_altmagweaponarray find _gun)};
    if (CLY_unlimitedammo and _gun in CLY_unlimitedaltarray) then {_mag=CLY_unlimitedaltmagarray select (CLY_unlimitedaltarray find _gun)};
    _magcount=CLY_ammodistrule select 1;
    _magtype=getNumber (configFile/"CfgMagazines"/_mag/"type");
    
    //Grenade launcher
    _glmag="none";
    if (_gun in CLY_glarray) then {_glmag=getArray (configFile/"CfgWeapons"/_gun/(_muzzles select 1)/"magazines") select 0};
    _glmagcount=CLY_gldistrule select 1;
    
    //Hand grenades
    _nadecount=CLY_handgrenadesadded;
    if (_weapontype==4 or _gun in CLY_glarray and CLY_gldistrule select 0==1) then {_nadecount=0};
    
    //Secondary handgun
    _sechandgun=CLY_secondaryhandgunpool select (floor (random count CLY_secondaryhandgunpool));
    _sechandgunmag=getArray (configFile/"CfgWeapons"/_sechandgun/"magazines") select 0;
    
    //Secondary launcher
    _seclauncher=CLY_secondarylauncherpool select (floor (random count CLY_secondarylauncherpool));
    _seclaunchermag=getArray (configFile/"CfgWeapons"/_seclauncher/"magazines") select 0;
    _seclaunchermagsize=getNumber (configFile/"CfgMagazines"/_mag/"type")/256;
    
    if (_seclauncher in CLY_altmagweaponarray) then {_seclaunchermag=CLY_altmagarray select (CLY_altmagweaponarray find _seclauncher)};
    if (CLY_unlimitedammo and _seclauncher in CLY_unlimitedaltarray) then {_seclaunchermag=CLY_unlimitedaltmagarray select (CLY_unlimitedaltarray find _seclauncher)};
    _seclauncherspace=(CLY_secondaryweapon select 1)*_seclaunchermagsize;
    if (_weapontype==5) then {_seclauncherspace=0};
    
    
    
    //--Ammo count finetuning--
    //Magazine size
    _magsize=ceil (_magtype/256);
    _nadesize=getNumber (configFile/"CfgMagazines"/_mag/"type")/256;
    
    if (CLY_ammodistrule select 0==1 and _magsize>1) then {_magcount=ceil _magcount*(1/_magsize)};
    
    //Bullet count
    _bulletcount=getNumber (configFile/"CfgMagazines"/_mag/"count");
    if (CLY_ammodistrule select 0==2) then {_magcount=ceil _magcount*(1/_bulletcount)};
    
    //Remove primary mags to make way for grenades and missiles
    if (_magcount*_magsize+_nadecount*_nadesize+_seclauncherspace>12 and _magsize>1) then {_magcount=floor (12-_nadecount*_nadesize+_seclauncherspace)*(1/_magsize)};
    if (_magcount+_nadecount*_nadesize+_seclauncherspace>12 and _weapontype!=2) then {_magcount=12-(_nadecount*_nadesize+_seclauncherspace)};
    
    //Mag amount for handguns
    if (_magcount>8 and _weapontype==2) then {_magcount=8};
    if (_weapontype==2 and (CLY_ammodistrule select 3)>0) then {_magcount=CLY_ammodistrule select 3};
    
    //Maximum ammo for launchers depending on missile size
    if (CLY_ammodistrule select 2>0 and _weapontype==4) then {_magcount=CLY_ammodistrule select 2};
    if (_magcount>6 and _weapontype==4) then {_magcount=6};
    if (_magcount>2 and _weapontype==4 and _magsize==6) then {_magcount=2};
    
    //Remove underslung grenades to make way for secondary handgun mags
    if (_glmagcount>8) then {_glmagcount=8};
    if (_glmagcount+(CLY_secondaryweapon select 0)>8) then {_glmagcount=8-(CLY_secondaryweapon select 0)};
    ;//Ammo count finetuning//
    
    
    
    //Add magazines
    _magloop=0;
    while {_magloop<_magcount and !(_magloop==1 and CLY_unlimitedammo)} do {
        _unit addMagazine _mag;
        _magloop=_magloop+1;
    };
    _magloop=0;
    
    while {_magloop<_nadecount} do {
        _unit addMagazine CLY_handgrenadetype;
        _magloop=_magloop+1;
    };
    _magloop=0;
    
    while {_magloop<_glmagcount and _glmag!="none"} do {
        _unit addMagazine _glmag;
        _magloop=_magloop+1;
    };
    
    //Add primary weapon
    _unit addWeapon _gun;
    _muzzle=_gun;
    if (!("this" in _muzzles)) then {_muzzle=_muzzles select 0};
    _unit selectWeapon _muzzle;
    
    if (_weapontype==1 or _weapontype==5) then {_unit switchMove "amovpercmstpsraswrfldnon"};
    if (_weapontype==2) then {_unit switchMove "amovpercmstpsraswpstdnon"};
    if (_weapontype==4) then {_unit switchMove "amovpercmstpsraswlnrdnon"};
    
    //Secondary weapons
    _magloop=0;
    while {_magloop<(CLY_secondaryweapon select 0) and _weapontype!=2 and !(_magloop==1 and CLY_unlimitedammo) and (CLY_secondaryweapon select 0)!=0} do {
        _unit addMagazine _sechandgunmag;
        if (_magloop==0) then {_unit addWeapon _sechandgun};
        _magloop=_magloop+1;
    };
    _magloop=0;
    
    while {_magloop<(CLY_secondaryweapon select 1) and _weapontype!=5 and !(_magloop==1 and (CLY_unlimitedammo or _seclaunchermagsize==6)) and (CLY_secondaryweapon select 1)!=0} do {
        _unit addMagazine _seclaunchermag;
        if (_magloop==0) then {_unit addWeapon _seclauncher};
        _magloop=_magloop+1;
    };
    ;///Weapon load script///
    
    
    
    
    //---Condition checker---
    _looptime=time;
    _loopwait=0.1;
    CLY_heal=0;
    if (CLY_selfheal select 0==1 and local _unit and _grp==group _unit) then {
        CLY_heal=_unit addAction ["Heal","cly_heal.sqf",nil,2.5,false,true,"","damage player>0.05 and !(animationState player in CLY_healanims)"]
    };
    _vodkakills=score player+2;
    
    while {alive _unit} do {
        //Health regeneration
        if (CLY_selfheal select 0==2 and damage _unit>0) then {_unit setDamage (damage _unit)-(time-_looptime)/(CLY_selfheal select 1)};
        
        //Limb protection
        if (CLY_limbprotection==1 or CLY_limbprotection==3) then {_unit setHit ["legs",0]};
        if (CLY_limbprotection>2) then {_unit setHit ["hands",0]};
        
        //Save player vehicle for deathcam
        CLY_playervehicle=vehicle player;
        
        //Height detection for deathcam
        _anim=animationState _unit;
        if (_anim in CLY_standanims) then {CLY_playerheight=CLY_standheight};
        if (_anim in CLY_kneelanims) then {CLY_playerheight=CLY_kneelheight};
        if (_anim in CLY_proneanims) then {CLY_playerheight=CLY_proneheight};
        
        //Anti-prone
        if ((CLY_anticamp==1 or CLY_anticamp==3) and (_anim in CLY_proneanims) and canStand _unit) then {
            _unit playMove (CLY_kneelanims select (CLY_proneanims find _anim));
            titleText ["\n\nProning is disabled!","PLAIN",0.2]
        };
        
        //VODKA! after 3rd kill in a row
        if (score player>_vodkakills) then {_vodkakills=score player;player say "vodka2"};
        
        _looptime=time;
        sleep _loopwait;
    };
    
    //Player died - prepare for respawn
    [_unit] spawn cly_bodyremoval_fnc;
    _unit removeAction CLY_heal;
    _startdir=random 360;
};
