/////////////////////
// Coal Pit Script //
/////////////////////


local prevSetupTime = -999.0;
if ("CoalPit" in getroottable())
{
	prevSetupTime = ::CoalPit.lastSetupTime;
	::CoalPit.Events.clear(); // unhook the previous load's callbacks
}

::CoalPit <- {
	BALL_MODEL    = "models/props_gameplay/ball001.mdl",
	SPAWN_DELAY   = 0.3, // seconds after round start before holiday props spawn
	lastSetupTime = prevSetupTime,
	Events        = {}
};

//------------------------------------------------------------------------
// Helpers
//------------------------------------------------------------------------

// Spawn a list of entities of one class. Each entry only needs the keys that
// differ from `defaults`.
::CoalPit.SpawnList <- function(classname, entries, defaults = {})
{
	foreach (entry in entries)
	{
		local kv = clone defaults;
		foreach (key, val in entry)
			kv[key] <- val;
		SpawnEntityFromTable(classname, kv);
	}
}

// Run a line of script after `delay` seconds (queued on worldspawn).
::CoalPit.RunLater <- function(code, delay)
{
	EntFireByHandle(Entities.First(), "RunScriptCode", code, delay, null, null);
}

// Remove every prop_physics* using the beach ball model.
::CoalPit.KillBalls <- function()
{
	// Collect first: Kill() is immediate, which would break the iterator.
	local doomed = [];
	local ent = null;
	while (ent = Entities.FindByModel(ent, ::CoalPit.BALL_MODEL))
	{
		if (ent.GetClassname().find("prop_physics") == 0)
			doomed.append(ent);
	}

	foreach (e in doomed)
		e.Kill();

	if (doomed.len() > 0)
		printl("Coal Pit: removed " + doomed.len() + " ball prop(s)");
}

//------------------------------------------------------------------------
// Holidays
//------------------------------------------------------------------------

IncludeScript("coalpit/precache_sounds.nut");
IncludeScript("coalpit/holiday/soldier.nut",   ::CoalPit);
IncludeScript("coalpit/holiday/invasion.nut",  ::CoalPit);
IncludeScript("coalpit/holiday/halloween.nut", ::CoalPit);
IncludeScript("coalpit/holiday/summer.nut",    ::CoalPit);

::CoalPit.ApplyHolidays <- function()
{
	local t = {};
	LocalTime(t);
	local delay = ::CoalPit.SPAWN_DELAY;

	// Rick May / Soldier
	if (IsHolidayActive(Constants.EHoliday.kHoliday_Soldier))
	{
		::CoalPit.RunLater("::CoalPit.SpawnSoldier()", delay);
		printl("Coal Pit: enabled Soldier holiday event");
	}

	// Invasion anniversary (Oct 6)
	if (t.month == 10 && t.day == 6)
	{
		::CoalPit.RunLater("::CoalPit.SpawnInvasion()", delay);
		printl("Coal Pit: enabled Invasion anniversary event");
	}

	// Halloween / Full Moon
	if (IsHolidayActive(Constants.EHoliday.kHoliday_Halloween)
		|| IsHolidayActive(Constants.EHoliday.kHoliday_FullMoon))
	{
		EntFire("relay_halloween", "Trigger");
		::CoalPit.RunLater("::CoalPit.SpawnHalloween()", delay);
		printl("Coal Pit: enabled Halloween/Full Moon holiday event");
	}

	// End of the Line anniversary (Dec 8)
	if ((t.month == 12 && t.day == 8) || IsHolidayActive(Constants.EHoliday.kHoliday_EOTL))
	{
		EntFire("relay_eotl", "Trigger");
		printl("Coal Pit: enabled End of the Line anniversary event");
	}

	// Summer (disabled)
	//if (IsHolidayActive(Constants.EHoliday.kHoliday_Summer))
	//{
	//	::CoalPit.RunLater("::CoalPit.SpawnSummer()", delay);
	//	printl("Coal Pit: enabled Summer holiday event");
	//}
}

//------------------------------------------------------------------------
// Round start
//------------------------------------------------------------------------

// Script-spawned props are wiped by the round restart, so everything is
// re-applied every round.
::CoalPit.OnRoundStart <- function()
{
	// The event and a fresh load of this file can land on the same tick;
	// only do the work once.
	if (Time() - ::CoalPit.lastSetupTime < 1.0)
		return;
	::CoalPit.lastSetupTime = Time();

	::CoalPit.ApplyHolidays();
}

::CoalPit.Events.OnGameEvent_teamplay_round_start <- function(params)
{
	::CoalPit.OnRoundStart();
}

//------------------------------------------------------------------------
// Setup end
//------------------------------------------------------------------------

// Balls stay up during setup and are removed the moment it ends
::CoalPit.Events.OnGameEvent_teamplay_setup_finished <- function(params)
{
	::CoalPit.KillBalls();
}

__CollectGameEventCallbacks(::CoalPit.Events);

// Also run now, in case this file is loaded after the current round began.
::CoalPit.OnRoundStart();
