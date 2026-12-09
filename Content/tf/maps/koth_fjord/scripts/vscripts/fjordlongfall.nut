PrecacheSound("ScoutLongFall")
PrecacheSound("SniperLongFall")
PrecacheSound("SoldierLongFall")
PrecacheSound("DemomanLongFall")
PrecacheSound("MedicLongFall")
PrecacheSound("HeavyLongFall")
PrecacheSound("PyroLongFall")
PrecacheSound("SpyLongFall")
PrecacheSound("EngineerLongFall")

function FjordLongFall()
{
    local sounds = [
        "ScoutLongFall",
        "SniperLongFall",
        "SoldierLongFall",
        "DemomanLongFall",
        "MedicLongFall",
        "HeavyLongFall",
        "PyroLongFall",
        "SpyLongFall",
        "EngineerLongFall"
    ];

    local player_class = activator.GetPlayerClass();
    
    if (player_class >= 1 && player_class <= 9)
    {
        EmitSoundEx({
            sound_name = sounds[player_class - 1],
            entity = activator
        });
    }
}

function FjordLongFallStop()
{
        StopSoundOn("ScoutLongFall", activator);
        StopSoundOn("SniperLongFall", activator);
        StopSoundOn("SoldierLongFall", activator);
        StopSoundOn("DemomanLongFall", activator);
        StopSoundOn("MedicLongFall", activator);
        StopSoundOn("HeavyLongFall", activator);
        StopSoundOn("PyroLongFall", activator);
        StopSoundOn("SpyLongFall", activator);
        StopSoundOn("EngineerLongFall", activator);
}