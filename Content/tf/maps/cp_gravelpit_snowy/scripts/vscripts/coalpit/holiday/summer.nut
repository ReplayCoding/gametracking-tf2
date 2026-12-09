// Summer soccer balls. Included by coalpit/main.nut (currently disabled there).
// These are prop_soccer_ball, not prop_physics, so the round-start ball
// cleanup in main.nut leaves them alone.

function SpawnSummer()
{
	::CoalPit.SpawnList("prop_soccer_ball", [
		{ origin = "1072 3868 -432" },
		{ origin = "-4768 1312 -488" },
	], {
		targetname = "summer_ball",
		model      = "models/props_gameplay/ball001.mdl"
	});
}
