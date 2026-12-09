// Invasion anniversary props. Included by coalpit/main.nut.

function SpawnInvasion()
{
	::CoalPit.SpawnList("prop_dynamic", [
		// cases (solid, cast shadows)
		{ origin = "-1346.93 2148.89 -591.94", angles = "4.91624 14.6057 -4.90866",
		  model = "models/workshop/cases/invasion_case/invasion_case.mdl",
		  solid = "6", disableshadows = "0", disablereceiveshadows = "0" },
		{ origin = "-2856.83 1206.47 143", angles = "0 14.5 0",
		  model = "models/workshop/cases/invasion_case/invasion_case_rare.mdl",
		  solid = "6", disableshadows = "0", disablereceiveshadows = "0" },

		// posters
		{ origin = "-2848 1222 28.0046", angles = "0 180 0",
		  model = "models/props_teaser/update_invasion_poster002.mdl", modelscale = "0.72" },
		{ origin = "-1351 2104 -523", angles = "0 14.5 0",
		  model = "models/props_teaser/update_invasion_poster001.mdl" },

		// coins
		{ origin = "-4605.98 1138 -503.681", angles = "-90 59 0",
		  model = "models/player/items/crafting/coin_invasion.mdl",
		  fademindist = "500", fademaxdist = "600" },
		{ origin = "1056.99 3625 -376.859", angles = "-90 71 0",
		  model = "models/player/items/crafting/coin_invasion.mdl",
		  fademindist = "300", fademaxdist = "400" },
	], {
		targetname            = "invasion_props",
		skin                  = "0",
		solid                 = "0",
		modelscale            = "1",
		disableshadows        = "1",
		disablereceiveshadows = "1"
	});
}
