// Halloween / Full Moon decorations. Included by coalpit/main.nut.

function SpawnHalloween()
{
	SpawnEntityFromTable("info_particle_system", {
		targetname    = "halloween.garg01particles",
		origin        = "-1841 2153 -312",
		angles        = "0 0 0",
		effect_name   = "unusual_souls_green_rising",
		flag_as_weather = "0",
		start_active  = "0"
	});

	::CoalPit.SpawnList("prop_dynamic", [
		{ targetname = "halloween.garg01", origin = "-1841 2153 -342", angles = "0 139 0",
		  model = "models/props_halloween/gargoyle_backpack.mdl",
		  modelscale = "1.0", fademindist = "900", fademaxdist = "900", fadescale = "0" },

		{ targetname = "halloween.jack01", origin = "-3984 1432 -466", angles = "0 191 0",
		  model = "models/props_halloween/jackolantern_01.mdl",
		  modelscale = ".85", fademindist = "1300", fademaxdist = "1200", fadescale = "1" },

		{ targetname = "halloween.jack02", origin = "75 3779 -421", angles = "0 1.50001 0",
		  model = "models/props_halloween/jackolantern_02.mdl",
		  modelscale = "1", fademindist = "1300", fademaxdist = "1400", fadescale = "1" },
	], {
		solid                 = "6",
		disableshadows        = "1",
		disablereceiveshadows = "1"
	});
}
