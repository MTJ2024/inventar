return {
	['testburger'] = {
		label = 'Test Burger',
		weight = 220,
		degrade = 60,
		client = {
			image = 'burger_chicken.png',
			status = { hunger = 200000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
			export = 'ox_inventory_examples.testburger'
		},
		server = {
			export = 'ox_inventory_examples.testburger',
			test = 'what an amazingly delicious burger, amirite?'
		},
		buttons = {
			{
				label = 'Lick it',
				action = function(slot)
					print('You licked the burger')
				end
			},
			{
				label = 'Squeeze it',
				action = function(slot)
					print('You squeezed the burger :(')
				end
			},
			{
				label = 'What do you call a vegan burger?',
				group = 'Hamburger Puns',
				action = function(slot)
					print('A misteak.')
				end
			},
			{
				label = 'What do frogs like to eat with their hamburgers?',
				group = 'Hamburger Puns',
				action = function(slot)
					print('French flies.')
				end
			},
			{
				label = 'Why were the burger and fries running?',
				group = 'Hamburger Puns',
				action = function(slot)
					print('Because they\'re fast food.')
				end
			}
		},
		consume = 0.3
	},

	['bandage'] = {
		label = 'Bandage',
		weight = 115,
		client = {
			anim = { dict = 'missheistdockssetup1clipboard@idle_a', clip = 'idle_a', flag = 49 },
			prop = { model = `prop_rolled_sock_02`, pos = vec3(-0.14, -0.14, -0.08), rot = vec3(-50.0, -50.0, 0.0) },
			disable = { move = true, car = true, combat = true },
			usetime = 2500,
		}
	},

	['black_money'] = {
		label = 'Dirty Money',
	},

	['burger'] = {
		label = 'Burger',
		weight = 220,
		client = {
			status = { hunger = 200000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
			notification = 'You ate a delicious burger'
		},
	},

	['sprunk'] = {
		label = 'Sprunk',
		weight = 350,
		client = {
			status = { thirst = 200000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ld_can_01`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			usetime = 2500,
			notification = 'You quenched your thirst with a sprunk'
		}
	},

	['parachute'] = {
		label = 'Parachute',
		weight = 8000,
		stack = false,
		client = {
			anim = { dict = 'clothingshirt', clip = 'try_shirt_positive_d' },
			usetime = 1500
		}
	},

	['garbage'] = {
		label = 'Garbage',
	},

	['paperbag'] = {
		label = 'Paper Bag',
		weight = 1,
		stack = false,
		close = false,
		consume = 0
	},

	['identification'] = {
		label = 'Identification',
		client = {
			image = 'card_id.png'
		}
	},

	['panties'] = {
		label = 'Knickers',
		weight = 10,
		consume = 0,
		client = {
			status = { thirst = -100000, stress = -25000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_cs_panties_02`, pos = vec3(0.03, 0.0, 0.02), rot = vec3(0.0, -13.5, -1.5) },
			usetime = 2500,
		}
	},

	['lockpick'] = {
		label = 'Lockpick',
		weight = 160,
	},

	['phone'] = {
		label = 'Phone',
		weight = 190,
		stack = false,
		consume = 0,
		client = {
			add = function(total)
				if total > 0 then
					pcall(function() return exports.npwd:setPhoneDisabled(false) end)
				end
			end,

			remove = function(total)
				if total < 1 then
					pcall(function() return exports.npwd:setPhoneDisabled(true) end)
				end
			end
		}
	},

	['money'] = {
		label = 'Money',
	},

	['mustard'] = {
		label = 'Mustard',
		weight = 500,
		client = {
			status = { hunger = 25000, thirst = 25000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_food_mustard`, pos = vec3(0.01, 0.0, -0.07), rot = vec3(1.0, 1.0, -1.5) },
			usetime = 2500,
			notification = 'You.. drank mustard'
		}
	},

	['water'] = {
		label = 'Water',
		weight = 500,
		client = {
			status = { thirst = 200000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ld_flow_bottle`, pos = vec3(0.03, 0.03, 0.02), rot = vec3(0.0, 0.0, -1.5) },
			usetime = 2500,
			cancel = true,
			notification = 'You drank some refreshing water'
		}
	},

	['radio'] = {
		label = 'Radio',
		weight = 1000,
		stack = false,
		allowArmed = true
	},

	['armour'] = {
		label = 'Bulletproof Vest',
		weight = 3000,
		stack = false,
		client = {
			anim = { dict = 'clothingshirt', clip = 'try_shirt_positive_d' },
			usetime = 3500
		}
	},

	['clothing'] = {
		label = 'Clothing',
		consume = 0,
	},

	['mastercard'] = {
		label = 'Fleeca Card',
		stack = false,
		weight = 10,
		client = {
			image = 'card_bank.png'
		}
	},

	['scrapmetal'] = {
		label = 'Scrap Metal',
		weight = 80,
	},

	["advancedrepairkit"] = {
		label = "Profi Reparatur-Kit",
		weight = 8,
		stack = true,
		close = true,
	},

	["alive_chicken"] = {
		label = "Living chicken",
		weight = 1,
		stack = true,
		close = true,
	},

	["bait_bread"] = {
		label = "Brot",
		weight = 5,
		stack = true,
		close = true,
	},

	["bait_livefish"] = {
		label = "Lebendköder",
		weight = 100,
		stack = true,
		close = true,
	},

	["bait_lure"] = {
		label = "Kunstköder",
		weight = 30,
		stack = true,
		close = true,
	},

	["bait_night"] = {
		label = "Nachtköder",
		weight = 50,
		stack = true,
		close = true,
	},

	["bait_premium"] = {
		label = "Premium-Köder",
		weight = 60,
		stack = true,
		close = true,
	},

	["bait_shrimp"] = {
		label = "Garnelen",
		weight = 20,
		stack = true,
		close = true,
	},

	["bait_specialmix"] = {
		label = "Spezial-Mix",
		weight = 40,
		stack = true,
		close = true,
	},

	["bait_squid"] = {
		label = "Tintenfisch-Köder",
		weight = 50,
		stack = true,
		close = true,
	},

	["bait_worms"] = {
		label = "Würmer",
		weight = 10,
		stack = true,
		close = true,
	},

	["beer"] = {
		label = "Bier",
		weight = 1,
		stack = true,
		close = true,
	},

	["blowpipe"] = {
		label = "Blowtorch",
		weight = 2,
		stack = true,
		close = true,
	},

	["bread"] = {
		label = "Brot",
		weight = 1,
		stack = true,
		close = true,
	},

	["cannabis"] = {
		label = "Cannabis",
		weight = 3,
		stack = true,
		close = true,
	},

	["carokit"] = {
		label = "Body Kit",
		weight = 3,
		stack = true,
		close = true,
	},

	["carotool"] = {
		label = "Tools",
		weight = 2,
		stack = true,
		close = true,
	},

	["chips"] = {
		label = "Chips",
		weight = 1,
		stack = true,
		close = true,
	},

	["chocolate"] = {
		label = "Schokolade",
		weight = 1,
		stack = true,
		close = true,
	},

	["cigarette"] = {
		label = "Zigaretten",
		weight = 1,
		stack = true,
		close = true,
	},

	["cleaningkit"] = {
		label = "Reinigungsset",
		weight = 2,
		stack = true,
		close = true,
	},

	["clothe"] = {
		label = "Cloth",
		weight = 1,
		stack = true,
		close = true,
	},

	["coffee"] = {
		label = "Kaffee",
		weight = 1,
		stack = true,
		close = true,
	},

	["cola"] = {
		label = "Cola",
		weight = 1,
		stack = true,
		close = true,
	},

	["copper"] = {
		label = "Copper",
		weight = 1,
		stack = true,
		close = true,
	},

	["cutted_wood"] = {
		label = "Cut wood",
		weight = 1,
		stack = true,
		close = true,
	},

	["diamond"] = {
		label = "Diamond",
		weight = 1,
		stack = true,
		close = true,
	},

	["donut"] = {
		label = "Donut",
		weight = 1,
		stack = true,
		close = true,
	},

	["energy_drink"] = {
		label = "Energy Drink",
		weight = 1,
		stack = true,
		close = true,
	},

	["essence"] = {
		label = "Gas",
		weight = 1,
		stack = true,
		close = true,
	},

	["fabric"] = {
		label = "Fabric",
		weight = 1,
		stack = true,
		close = true,
	},

	["fish"] = {
		label = "Fish",
		weight = 1,
		stack = true,
		close = true,
	},

	["fish_anchovy"] = {
		label = "Sardelle",
		weight = 35,
		stack = true,
		close = true,
	},

	["fish_barracuda"] = {
		label = "Barrakuda",
		weight = 8000,
		stack = true,
		close = true,
	},

	["fish_bluefin_tuna"] = {
		label = "Blauflossenthun",
		weight = 150000,
		stack = true,
		close = true,
	},

	["fish_cod"] = {
		label = "Kabeljau",
		weight = 2000,
		stack = true,
		close = true,
	},

	["fish_dogfish"] = {
		label = "Dornhai (ILLEGAL)",
		weight = 5000,
		stack = true,
		close = true,
	},

	["fish_flounder"] = {
		label = "Flunder",
		weight = 1500,
		stack = true,
		close = true,
	},

	["fish_giantsquid"] = {
		label = "Riesen-Kalmar",
		weight = 100000,
		stack = true,
		close = true,
	},

	["fish_halibut"] = {
		label = "Heilbutt",
		weight = 5000,
		stack = true,
		close = true,
	},

	["fish_herring"] = {
		label = "Hering",
		weight = 100,
		stack = true,
		close = true,
	},

	["fish_mackerel"] = {
		label = "Makrele",
		weight = 300,
		stack = true,
		close = true,
	},

	["fish_mahi"] = {
		label = "Goldmakrele (Mahi-Mahi)",
		weight = 10000,
		stack = true,
		close = true,
	},

	["fish_marlin"] = {
		label = "Blauer Marlin",
		weight = 200000,
		stack = true,
		close = true,
	},

	["fish_pufferfish"] = {
		label = "Kugelfisch (ILLEGAL)",
		weight = 1000,
		stack = true,
		close = true,
	},

	["fish_sardine"] = {
		label = "Sardine",
		weight = 50,
		stack = true,
		close = true,
	},

	["fish_seabass"] = {
		label = "Wolfsbarsch",
		weight = 3000,
		stack = true,
		close = true,
	},

	["fish_sunfish"] = {
		label = "Mondfisch",
		weight = 500000,
		stack = true,
		close = true,
	},

	["fish_swordfish"] = {
		label = "Schwertfisch",
		weight = 30000,
		stack = true,
		close = true,
	},

	["fish_tuna"] = {
		label = "Thunfisch",
		weight = 20000,
		stack = true,
		close = true,
	},

	["fish_whaleshark"] = {
		label = "Walhai (ILLEGAL)",
		weight = 1000000,
		stack = true,
		close = true,
	},

	["fish_whiteshark"] = {
		label = "Weißer Hai (ILLEGAL)",
		weight = 800000,
		stack = true,
		close = true,
	},

	["fixkit"] = {
		label = "Fix-Kit",
		weight = 3,
		stack = true,
		close = true,
	},

	["fixtool"] = {
		label = "Repair Tools",
		weight = 2,
		stack = true,
		close = true,
	},

	["gazbottle"] = {
		label = "Gas Bottle",
		weight = 2,
		stack = true,
		close = true,
	},

	["gold"] = {
		label = "Gold",
		weight = 1,
		stack = true,
		close = true,
	},

	["gps_remover"] = {
		label = "GPS Remover Tool",
		weight = 180,
		stack = true,
		close = true,
	},

	["gps_tracker_1h"] = {
		label = "GPS-Tracker 1 Stunde",
		weight = 200,
		stack = true,
		close = true,
	},

	["gps_tracker_24h"] = {
		label = "GPS-Tracker 24 Stunden",
		weight = 250,
		stack = true,
		close = true,
	},

	["gps_tracker_permanent"] = {
		label = "GPS-Tracker Permanent",
		weight = 300,
		stack = true,
		close = true,
	},

	["hotdog"] = {
		label = "Hotdog",
		weight = 1,
		stack = true,
		close = true,
	},

	["icecream"] = {
		label = "Eiscreme",
		weight = 1,
		stack = true,
		close = true,
	},

	["iron"] = {
		label = "Iron",
		weight = 1,
		stack = true,
		close = true,
	},

	["jerrycan"] = {
		label = "Benzinkanister",
		weight = 10,
		stack = true,
		close = true,
	},

	["juice"] = {
		label = "Saft",
		weight = 1,
		stack = true,
		close = true,
	},

	["license_fishing_a_120"] = {
		label = "Industrie-Patent A (120 Tage)",
		weight = 0,
		stack = true,
		close = true,
	},

	["license_fishing_a_30"] = {
		label = "Industrie-Patent A (30 Tage)",
		weight = 0,
		stack = true,
		close = true,
	},

	["license_fishing_a_7"] = {
		label = "Industrie-Patent A (7 Tage)",
		weight = 0,
		stack = true,
		close = true,
	},

	["license_fishing_b_120"] = {
		label = "Kapitäns-Patent B (120 Tage)",
		weight = 0,
		stack = true,
		close = true,
	},

	["license_fishing_b_30"] = {
		label = "Kapitäns-Patent B (30 Tage)",
		weight = 0,
		stack = true,
		close = true,
	},

	["license_fishing_b_7"] = {
		label = "Kapitäns-Patent B (7 Tage)",
		weight = 0,
		stack = true,
		close = true,
	},

	["license_fishing_c_120"] = {
		label = "Angel-Schein C (120 Tage)",
		weight = 0,
		stack = true,
		close = true,
	},

	["license_fishing_c_30"] = {
		label = "Angel-Schein C (30 Tage)",
		weight = 0,
		stack = true,
		close = true,
	},

	["license_fishing_c_7"] = {
		label = "Angel-Schein C (7 Tage)",
		weight = 0,
		stack = true,
		close = true,
	},

	["lighter"] = {
		label = "Feuerzeug",
		weight = 1,
		stack = true,
		close = true,
	},

	["marijuana"] = {
		label = "Marijuana",
		weight = 2,
		stack = true,
		close = true,
	},

	["medikit"] = {
		label = "Medikit",
		weight = 2,
		stack = true,
		close = true,
	},

	["milk"] = {
		label = "Milch",
		weight = 1,
		stack = true,
		close = true,
	},

	["net_basic"] = {
		label = "Einfaches Fischernetz",
		weight = 500,
		stack = true,
		close = true,
	},

	["net_gillnet"] = {
		label = "Kiemennetz",
		weight = 800,
		stack = true,
		close = true,
	},

	["net_handline"] = {
		label = "Handleine",
		weight = 200,
		stack = true,
		close = true,
	},

	["net_industrial"] = {
		label = "Industrie-Netz",
		weight = 2000,
		stack = true,
		close = true,
	},

	["net_longliner"] = {
		label = "Langleine",
		weight = 1500,
		stack = true,
		close = true,
	},

	["net_trawl"] = {
		label = "Schleppnetz",
		weight = 1000,
		stack = true,
		close = true,
	},

	["newspaper"] = {
		label = "Zeitung",
		weight = 1,
		stack = true,
		close = true,
	},

	["nitro"] = {
		label = "Nitro",
		weight = 5,
		stack = true,
		close = true,
	},

	["packaged_chicken"] = {
		label = "Chicken fillet",
		weight = 1,
		stack = true,
		close = true,
	},

	["packaged_plank"] = {
		label = "Packaged wood",
		weight = 1,
		stack = true,
		close = true,
	},

	["petrol"] = {
		label = "Oil",
		weight = 1,
		stack = true,
		close = true,
	},

	["petrol_raffin"] = {
		label = "Processed oil",
		weight = 1,
		stack = true,
		close = true,
	},

	["pizza"] = {
		label = "Pizza",
		weight = 1,
		stack = true,
		close = true,
	},

	["repairkit"] = {
		label = "Reparatur-Kit",
		weight = 5,
		stack = true,
		close = true,
	},

	["sandwich"] = {
		label = "Sandwich",
		weight = 1,
		stack = true,
		close = true,
	},

	["slaughtered_chicken"] = {
		label = "Slaughtered chicken",
		weight = 1,
		stack = true,
		close = true,
	},

	["stone"] = {
		label = "Stone",
		weight = 1,
		stack = true,
		close = true,
	},

	["taco"] = {
		label = "Taco",
		weight = 1,
		stack = true,
		close = true,
	},

	["washed_stone"] = {
		label = "Washed stone",
		weight = 1,
		stack = true,
		close = true,
	},

	["wood"] = {
		label = "Wood",
		weight = 1,
		stack = true,
		close = true,
	},

	["wool"] = {
		label = "Wool",
		weight = 1,
		stack = true,
		close = true,
	},

	["cert_practice_bike"] = {
		label = "Zertifikat Praxis (Motorrad)",
		weight = 1,
		stack = true,
		close = true,
	},

	["cert_practice_heli"] = {
		label = "Zertifikat Praxis (Hubschrauber)",
		weight = 1,
		stack = true,
		close = true,
	},

	["cert_practice_pkw"] = {
		label = "Zertifikat Praxis (PKW)",
		weight = 1,
		stack = true,
		close = true,
	},

	["cert_practice_plane"] = {
		label = "Zertifikat Praxis (Flugzeug)",
		weight = 1,
		stack = true,
		close = true,
	},

	["cert_practice_truck"] = {
		label = "Zertifikat Praxis (LKW)",
		weight = 1,
		stack = true,
		close = true,
	},

	["cert_theory_bike"] = {
		label = "Zertifikat Theorie (Motorrad)",
		weight = 1,
		stack = true,
		close = true,
	},

	["cert_theory_heli"] = {
		label = "Zertifikat Theorie (Hubschrauber)",
		weight = 1,
		stack = true,
		close = true,
	},

	["cert_theory_pkw"] = {
		label = "Zertifikat Theorie (PKW)",
		weight = 1,
		stack = true,
		close = true,
	},

	["cert_theory_plane"] = {
		label = "Zertifikat Theorie (Flugzeug)",
		weight = 1,
		stack = true,
		close = true,
	},

	["cert_theory_truck"] = {
		label = "Zertifikat Theorie (LKW)",
		weight = 1,
		stack = true,
		close = true,
	},
['pet_food_basic']    = { label = 'Hundefutter',          weight = 200, stack = true, close = true },
['pet_food_premium']  = { label = 'Premium Hundefutter',  weight = 300, stack = true, close = true },
['pet_food_treat']    = { label = 'Leckerli',             weight = 50,  stack = true, close = true },
['pet_water']         = { label = 'Wassernapf',           weight = 300, stack = true, close = true },
['pet_water_premium'] = { label = 'Frisches Quellwasser', weight = 400, stack = true, close = true },

  ['toolbox'] = {
        label = 'Werkzeugkasten',
        weight = 5000,
        stack = false,
        close = true,
        description = 'Ein professioneller Werkzeugkasten mit allem was man braucht.',
    },

    ['wrench'] = {
        label = 'Schraubenschlüssel',
        weight = 1000,
        stack = true,
        close = true,
        description = 'Ein robuster Schraubenschlüssel.',
    },

    ['jackstand'] = {
        label = 'Wagenheber',
        weight = 8000,
        stack = false,
        close = true,
        description = 'Hydraulischer Wagenheber zum Anheben von Fahrzeugen.',
    },

    ['obd_scanner'] = {
        label = 'OBD Diagnosegerät',
        weight = 500,
        stack = false,
        close = true,
        description = 'Elektronisches Diagnosegerät für Fahrzeuganalyse.',
    },

    ['spraypaint'] = {
        label = 'Sprühfarbe',
        weight = 500,
        stack = true,
        close = true,
        description = 'Professionelle Sprühfarbe für Fahrzeuglackierung.',
    },

    ['polishing_kit'] = {
        label = 'Polier-Set',
        weight = 2000,
        stack = true,
        close = true,
        description = 'Polier- und Reinigungsset für Fahrzeugpflege.',
    },

    -- ========== MOTOR & ANTRIEB ==========
    ['engine_oil'] = {
        label = 'Motoröl',
        weight = 2000,
        stack = true,
        close = true,
        description = '5W-30 Hochleistungs-Motoröl (5 Liter).',
    },

    ['spark_plugs'] = {
        label = 'Zündkerzen',
        weight = 200,
        stack = true,
        close = true,
        description = 'Hochleistungs-Zündkerzen Set (4 Stück).',
    },

    ['air_filter'] = {
        label = 'Luftfilter',
        weight = 300,
        stack = true,
        close = true,
        description = 'Sport-Luftfilter für bessere Motorleistung.',
    },

    ['brake_pads'] = {
        label = 'Bremsbeläge',
        weight = 1500,
        stack = true,
        close = true,
        description = 'Performance Bremsbeläge für alle Achsen.',
    },

    -- ========== REIFEN ==========
    ['tire_standard'] = {
        label = 'Standard-Reifen',
        weight = 8000,
        stack = true,
        close = true,
        description = 'Standard Autoreifen für den Alltag.',
    },

    ['tire_sport'] = {
        label = 'Sport-Reifen',
        weight = 7000,
        stack = true,
        close = true,
        description = 'Hochleistungs-Sportreifen für maximalen Grip.',
    },

    ['tire_offroad'] = {
        label = 'Offroad-Reifen',
        weight = 10000,
        stack = true,
        close = true,
        description = 'Geländereifen für schwieriges Terrain.',
    },

    -- ========== KAROSSERIE ==========
    ['body_panel'] = {
        label = 'Karosserieteil',
        weight = 5000,
        stack = true,
        close = true,
        description = 'Universal Ersatz-Karosserieteil.',
    },

    ['window_glass'] = {
        label = 'Fensterglas',
        weight = 3000,
        stack = true,
        close = true,
        description = 'Sicherheitsglas für Fahrzeugfenster.',
    },

    -- ========== TUNING PARTS (Performance) ==========
    ['turbo_kit'] = {
        label = 'Turbo-Kit',
        weight = 15000,
        stack = false,
        close = true,
        description = 'Turbolader-Einbausatz für massive Leistungssteigerung.',
    },

    ['nos_bottle'] = {
        label = 'NOS Flasche',
        weight = 5000,
        stack = true,
        close = true,
        description = 'Lachgas-Flasche für Nitro-Einbau.',
    },

    ['exhaust_system'] = {
        label = 'Auspuffanlage',
        weight = 8000,
        stack = false,
        close = true,
        description = 'Sport-Auspuffanlage für besseren Sound und Leistung.',
    },

    ['suspension_kit'] = {
        label = 'Fahrwerk-Kit',
        weight = 12000,
        stack = false,
        close = true,
        description = 'Komplettes Fahrwerk-Set für Tieferlegung/Höherlegung.',
    },

    -- ========== TUNING PARTS (Visuell & Extras) ==========
    ['neon_kit'] = {
        label = 'Neon-Kit',
        weight = 2000,
        stack = true,
        close = true,
        description = 'LED Unterbodenbeleuchtung in verschiedenen Farben.',
    },

    ['tint_kit'] = {
        label = 'Tönungsfolie',
        weight = 500,
        stack = true,
        close = true,
        description = 'Scheibentönung in verschiedenen Verdunkelungsstufen.',
    },

    ['horn_kit'] = {
        label = 'Hupe',
        weight = 1000,
        stack = true,
        close = true,
        description = 'Custom Hupe zum Einbauen (verschiedene Sounds).',
    },

    ['xenon_kit'] = {
        label = 'Xenon-Kit',
        weight = 800,
        stack = true,
        close = true,
        description = 'Xenon-Scheinwerfer Set mit verschiedenen Farben.',
    },
	-- ox_inventory Items
-- Copy this content into: ox_inventory/data/items.lua
-- Total: 210 items


-- Pistolen
['WEAPON_PISTOL'] = {
    label = 'Pistol',
    weight = 970,
    stack = false,
    close = true,
    description = 'Pistol'
},
['WEAPON_PISTOL_MK2'] = {
    label = 'Pistol Mk2',
    weight = 970,
    stack = false,
    close = true,
    description = 'Pistol Mk2'
},
['WEAPON_COMBATPISTOL'] = {
    label = 'Combat Pistol',
    weight = 970,
    stack = false,
    close = true,
    description = 'Combat Pistol'
},
['WEAPON_APPISTOL'] = {
    label = 'AP Pistol',
    weight = 900,
    stack = false,
    close = true,
    description = 'AP Pistol'
},
['WEAPON_PISTOL50'] = {
    label = 'Pistol .50',
    weight = 1100,
    stack = false,
    close = true,
    description = 'Pistol .50'
},
['WEAPON_SNSPISTOL'] = {
    label = 'SNS Pistol',
    weight = 465,
    stack = false,
    close = true,
    description = 'SNS Pistol'
},
['WEAPON_SNSPISTOL_MK2'] = {
    label = 'SNS Pistol Mk2',
    weight = 465,
    stack = false,
    close = true,
    description = 'SNS Pistol Mk2'
},
['WEAPON_HEAVYPISTOL'] = {
    label = 'Heavy Pistol',
    weight = 1050,
    stack = false,
    close = true,
    description = 'Heavy Pistol'
},
['WEAPON_VINTAGEPISTOL'] = {
    label = 'Vintage Pistol',
    weight = 900,
    stack = false,
    close = true,
    description = 'Vintage Pistol'
},
['WEAPON_MARKSMANPISTOL'] = {
    label = 'Marksman Pistol',
    weight = 1000,
    stack = false,
    close = true,
    description = 'Marksman Pistol'
},
['WEAPON_REVOLVER'] = {
    label = 'Heavy Revolver',
    weight = 1100,
    stack = false,
    close = true,
    description = 'Heavy Revolver'
},
['WEAPON_REVOLVER_MK2'] = {
    label = 'Heavy Revolver Mk2',
    weight = 1100,
    stack = false,
    close = true,
    description = 'Heavy Revolver Mk2'
},
['WEAPON_DOUBLEACTION'] = {
    label = 'Double Action Revolver',
    weight = 1000,
    stack = false,
    close = true,
    description = 'Double Action Revolver'
},
['WEAPON_CERAMICPISTOL'] = {
    label = 'Ceramic Pistol',
    weight = 800,
    stack = false,
    close = true,
    description = 'Ceramic Pistol'
},
['WEAPON_NAVYREVOLVER'] = {
    label = 'Navy Revolver',
    weight = 1100,
    stack = false,
    close = true,
    description = 'Navy Revolver'
},
['WEAPON_GADGETPISTOL'] = {
    label = 'Perico Pistol',
    weight = 900,
    stack = false,
    close = true,
    description = 'Perico Pistol'
},
['WEAPON_STUNGUN'] = {
    label = 'Stun Gun',
    weight = 600,
    stack = false,
    close = true,
    description = 'Stun Gun'
},
['WEAPON_FLAREGUN'] = {
    label = 'Flare Gun',
    weight = 500,
    stack = false,
    close = true,
    description = 'Flare Gun'
},
['WEAPON_PISTOLXM3'] = {
    label = 'WM 29 Pistol',
    weight = 900,
    stack = false,
    close = true,
    description = 'WM 29 Pistol'
},
['WEAPON_MACHINEPISTOL'] = {
    label = 'Machine Pistol',
    weight = 1100,
    stack = false,
    close = true,
    description = 'Machine Pistol'
},

-- SMGs
['WEAPON_MICROSMG'] = {
    label = 'Micro SMG',
    weight = 1800,
    stack = false,
    close = true,
    description = 'Micro SMG'
},
['WEAPON_SMG'] = {
    label = 'SMG',
    weight = 3100,
    stack = false,
    close = true,
    description = 'SMG'
},
['WEAPON_SMG_MK2'] = {
    label = 'SMG Mk2',
    weight = 3100,
    stack = false,
    close = true,
    description = 'SMG Mk2'
},
['WEAPON_ASSAULTSMG'] = {
    label = 'Assault SMG',
    weight = 2900,
    stack = false,
    close = true,
    description = 'Assault SMG'
},
['WEAPON_COMBATPDW'] = {
    label = 'Combat PDW',
    weight = 2700,
    stack = false,
    close = true,
    description = 'Combat PDW'
},
['WEAPON_MINISMG'] = {
    label = 'Mini SMG',
    weight = 2300,
    stack = false,
    close = true,
    description = 'Mini SMG'
},
['WEAPON_TECPISTOL'] = {
    label = 'Tactical SMG',
    weight = 2500,
    stack = false,
    close = true,
    description = 'Tactical SMG'
},
['WEAPON_GUSENBERG'] = {
    label = 'Gusenberg Sweeper',
    weight = 4300,
    stack = false,
    close = true,
    description = 'Gusenberg Sweeper'
},
['WEAPON_RAYCARBINE'] = {
    label = 'Unholy Hellbringer',
    weight = 3000,
    stack = false,
    close = true,
    description = 'Unholy Hellbringer'
},

-- Schrotflinten
['WEAPON_PUMPSHOTGUN'] = {
    label = 'Pump Shotgun',
    weight = 3400,
    stack = false,
    close = true,
    description = 'Pump Shotgun'
},
['WEAPON_PUMPSHOTGUN_MK2'] = {
    label = 'Pump Shotgun Mk2',
    weight = 3400,
    stack = false,
    close = true,
    description = 'Pump Shotgun Mk2'
},
['WEAPON_SAWNOFFSHOTGUN'] = {
    label = 'Sawed-Off Shotgun',
    weight = 2700,
    stack = false,
    close = true,
    description = 'Sawed-Off Shotgun'
},
['WEAPON_BULLPUPSHOTGUN'] = {
    label = 'Bullpup Shotgun',
    weight = 3100,
    stack = false,
    close = true,
    description = 'Bullpup Shotgun'
},
['WEAPON_ASSAULTSHOTGUN'] = {
    label = 'Assault Shotgun',
    weight = 3500,
    stack = false,
    close = true,
    description = 'Assault Shotgun'
},
['WEAPON_MUSKET'] = {
    label = 'Musket',
    weight = 4500,
    stack = false,
    close = true,
    description = 'Musket'
},
['WEAPON_HEAVYSHOTGUN'] = {
    label = 'Heavy Shotgun',
    weight = 3600,
    stack = false,
    close = true,
    description = 'Heavy Shotgun'
},
['WEAPON_DBSHOTGUN'] = {
    label = 'Double Barrel Shotgun',
    weight = 3000,
    stack = false,
    close = true,
    description = 'Double Barrel Shotgun'
},
['WEAPON_AUTOSHOTGUN'] = {
    label = 'Sweeper Shotgun',
    weight = 3700,
    stack = false,
    close = true,
    description = 'Sweeper Shotgun'
},
['WEAPON_COMBATSHOTGUN'] = {
    label = 'Combat Shotgun',
    weight = 3900,
    stack = false,
    close = true,
    description = 'Combat Shotgun'
},

-- Sturmgewehre
['WEAPON_ASSAULTRIFLE'] = {
    label = 'Assault Rifle',
    weight = 4500,
    stack = false,
    close = true,
    description = 'Assault Rifle'
},
['WEAPON_ASSAULTRIFLE_MK2'] = {
    label = 'Assault Rifle Mk2',
    weight = 4500,
    stack = false,
    close = true,
    description = 'Assault Rifle Mk2'
},
['WEAPON_CARBINERIFLE'] = {
    label = 'Carbine Rifle',
    weight = 3900,
    stack = false,
    close = true,
    description = 'Carbine Rifle'
},
['WEAPON_CARBINERIFLE_MK2'] = {
    label = 'Carbine Rifle Mk2',
    weight = 3900,
    stack = false,
    close = true,
    description = 'Carbine Rifle Mk2'
},
['WEAPON_ADVANCEDRIFLE'] = {
    label = 'Advanced Rifle',
    weight = 4100,
    stack = false,
    close = true,
    description = 'Advanced Rifle'
},
['WEAPON_SPECIALCARBINE'] = {
    label = 'Special Carbine',
    weight = 3800,
    stack = false,
    close = true,
    description = 'Special Carbine'
},
['WEAPON_SPECIALCARBINE_MK2'] = {
    label = 'Special Carbine Mk2',
    weight = 3800,
    stack = false,
    close = true,
    description = 'Special Carbine Mk2'
},
['WEAPON_BULLPUPRIFLE'] = {
    label = 'Bullpup Rifle',
    weight = 3700,
    stack = false,
    close = true,
    description = 'Bullpup Rifle'
},
['WEAPON_BULLPUPRIFLE_MK2'] = {
    label = 'Bullpup Rifle Mk2',
    weight = 3700,
    stack = false,
    close = true,
    description = 'Bullpup Rifle Mk2'
},
['WEAPON_COMPACTRIFLE'] = {
    label = 'Compact Rifle',
    weight = 3600,
    stack = false,
    close = true,
    description = 'Compact Rifle'
},
['WEAPON_MILITARYRIFLE'] = {
    label = 'Military Rifle',
    weight = 4300,
    stack = false,
    close = true,
    description = 'Military Rifle'
},
['WEAPON_HEAVYRIFLE'] = {
    label = 'Heavy Rifle',
    weight = 4200,
    stack = false,
    close = true,
    description = 'Heavy Rifle'
},
['WEAPON_TACTICALRIFLE'] = {
    label = 'Service Carbine',
    weight = 4000,
    stack = false,
    close = true,
    description = 'Service Carbine'
},
['WEAPON_BATTLERIFLE'] = {
    label = 'Battle Rifle',
    weight = 4400,
    stack = false,
    close = true,
    description = 'Battle Rifle'
},

-- Maschinengewehre
['WEAPON_MG'] = {
    label = 'MG',
    weight = 9000,
    stack = false,
    close = true,
    description = 'MG'
},
['WEAPON_COMBATMG'] = {
    label = 'Combat MG',
    weight = 10000,
    stack = false,
    close = true,
    description = 'Combat MG'
},
['WEAPON_COMBATMG_MK2'] = {
    label = 'Combat MG Mk2',
    weight = 10000,
    stack = false,
    close = true,
    description = 'Combat MG Mk2'
},
['WEAPON_GUSENBERG'] = {
    label = 'Gusenberg Sweeper',
    weight = 8000,
    stack = false,
    close = true,
    description = 'Gusenberg Sweeper'
},

-- Scharfschützengewehre
['WEAPON_SNIPERRIFLE'] = {
    label = 'Sniper Rifle',
    weight = 5500,
    stack = false,
    close = true,
    description = 'Sniper Rifle'
},
['WEAPON_HEAVYSNIPER'] = {
    label = 'Heavy Sniper',
    weight = 7000,
    stack = false,
    close = true,
    description = 'Heavy Sniper'
},
['WEAPON_HEAVYSNIPER_MK2'] = {
    label = 'Heavy Sniper Mk2',
    weight = 7000,
    stack = false,
    close = true,
    description = 'Heavy Sniper Mk2'
},
['WEAPON_MARKSMANRIFLE'] = {
    label = 'Marksman Rifle',
    weight = 4500,
    stack = false,
    close = true,
    description = 'Marksman Rifle'
},
['WEAPON_MARKSMANRIFLE_MK2'] = {
    label = 'Marksman Rifle Mk2',
    weight = 4500,
    stack = false,
    close = true,
    description = 'Marksman Rifle Mk2'
},
['WEAPON_PRECISIONRIFLE'] = {
    label = 'Precision Rifle',
    weight = 5000,
    stack = false,
    close = true,
    description = 'Precision Rifle'
},

-- Schwere Waffen
['WEAPON_RPG'] = {
    label = 'RPG',
    weight = 5000,
    stack = false,
    close = true,
    description = 'RPG'
},
['WEAPON_GRENADELAUNCHER'] = {
    label = 'Grenade Launcher',
    weight = 6000,
    stack = false,
    close = true,
    description = 'Grenade Launcher'
},
['WEAPON_GRENADELAUNCHER_SMOKE'] = {
    label = 'Grenade Launcher Smoke',
    weight = 6000,
    stack = false,
    close = true,
    description = 'Grenade Launcher Smoke'
},
['WEAPON_MINIGUN'] = {
    label = 'Minigun',
    weight = 38000,
    stack = false,
    close = true,
    description = 'Minigun'
},
['WEAPON_FIREWORK'] = {
    label = 'Firework Launcher',
    weight = 4000,
    stack = false,
    close = true,
    description = 'Firework Launcher'
},
['WEAPON_RAILGUN'] = {
    label = 'Railgun',
    weight = 8000,
    stack = false,
    close = true,
    description = 'Railgun'
},
['WEAPON_HOMINGLAUNCHER'] = {
    label = 'Homing Launcher',
    weight = 7000,
    stack = false,
    close = true,
    description = 'Homing Launcher'
},
['WEAPON_COMPACTLAUNCHER'] = {
    label = 'Compact Launcher',
    weight = 2500,
    stack = false,
    close = true,
    description = 'Compact Launcher'
},
['WEAPON_RAYMINIGUN'] = {
    label = 'Widowmaker',
    weight = 12000,
    stack = false,
    close = true,
    description = 'Widowmaker'
},
['WEAPON_EMPLAUNCHER'] = {
    label = 'Compact EMP Launcher',
    weight = 3000,
    stack = false,
    close = true,
    description = 'Compact EMP Launcher'
},

-- Wurfwaffen
['WEAPON_GRENADE'] = {
    label = 'Grenade',
    weight = 350,
    stack = false,
    close = true,
    description = 'Grenade'
},
['WEAPON_BZGAS'] = {
    label = 'BZ Gas',
    weight = 350,
    stack = false,
    close = true,
    description = 'BZ Gas'
},
['WEAPON_MOLOTOV'] = {
    label = 'Molotov Cocktail',
    weight = 450,
    stack = false,
    close = true,
    description = 'Molotov Cocktail'
},
['WEAPON_STICKYBOMB'] = {
    label = 'Sticky Bomb',
    weight = 450,
    stack = false,
    close = true,
    description = 'Sticky Bomb'
},
['WEAPON_PROXMINE'] = {
    label = 'Proximity Mine',
    weight = 500,
    stack = false,
    close = true,
    description = 'Proximity Mine'
},
['WEAPON_SNOWBALL'] = {
    label = 'Snowball',
    weight = 50,
    stack = false,
    close = true,
    description = 'Snowball'
},
['WEAPON_PIPEBOMB'] = {
    label = 'Pipe Bomb',
    weight = 400,
    stack = false,
    close = true,
    description = 'Pipe Bomb'
},
['WEAPON_BALL'] = {
    label = 'Ball',
    weight = 100,
    stack = false,
    close = true,
    description = 'Ball'
},
['WEAPON_SMOKEGRENADE'] = {
    label = 'Tear Gas',
    weight = 350,
    stack = false,
    close = true,
    description = 'Tear Gas'
},
['WEAPON_FLARE'] = {
    label = 'Flare',
    weight = 100,
    stack = false,
    close = true,
    description = 'Flare'
},

-- Nahkampf
['WEAPON_KNIFE'] = {
    label = 'Knife',
    weight = 300,
    stack = false,
    close = true,
    description = 'Knife'
},
['WEAPON_NIGHTSTICK'] = {
    label = 'Nightstick',
    weight = 800,
    stack = false,
    close = true,
    description = 'Nightstick'
},
['WEAPON_HAMMER'] = {
    label = 'Hammer',
    weight = 800,
    stack = false,
    close = true,
    description = 'Hammer'
},
['WEAPON_BAT'] = {
    label = 'Baseball Bat',
    weight = 900,
    stack = false,
    close = true,
    description = 'Baseball Bat'
},
['WEAPON_GOLFCLUB'] = {
    label = 'Golf Club',
    weight = 800,
    stack = false,
    close = true,
    description = 'Golf Club'
},
['WEAPON_CROWBAR'] = {
    label = 'Crowbar',
    weight = 1000,
    stack = false,
    close = true,
    description = 'Crowbar'
},
['WEAPON_BOTTLE'] = {
    label = 'Bottle',
    weight = 350,
    stack = false,
    close = true,
    description = 'Bottle'
},
['WEAPON_DAGGER'] = {
    label = 'Antique Cavalry Dagger',
    weight = 350,
    stack = false,
    close = true,
    description = 'Antique Cavalry Dagger'
},
['WEAPON_HATCHET'] = {
    label = 'Hatchet',
    weight = 900,
    stack = false,
    close = true,
    description = 'Hatchet'
},
['WEAPON_KNUCKLE'] = {
    label = 'Brass Knuckles',
    weight = 300,
    stack = false,
    close = true,
    description = 'Brass Knuckles'
},
['WEAPON_MACHETE'] = {
    label = 'Machete',
    weight = 1000,
    stack = false,
    close = true,
    description = 'Machete'
},
['WEAPON_FLASHLIGHT'] = {
    label = 'Flashlight',
    weight = 400,
    stack = false,
    close = true,
    description = 'Flashlight'
},
['WEAPON_SWITCHBLADE'] = {
    label = 'Switchblade',
    weight = 300,
    stack = false,
    close = true,
    description = 'Switchblade'
},
['WEAPON_POOLCUE'] = {
    label = 'Pool Cue',
    weight = 700,
    stack = false,
    close = true,
    description = 'Pool Cue'
},
['WEAPON_WRENCH'] = {
    label = 'Pipe Wrench',
    weight = 900,
    stack = false,
    close = true,
    description = 'Pipe Wrench'
},
['WEAPON_BATTLEAXE'] = {
    label = 'Battle Axe',
    weight = 1200,
    stack = false,
    close = true,
    description = 'Battle Axe'
},
['WEAPON_STONE_HATCHET'] = {
    label = 'Stone Hatchet',
    weight = 900,
    stack = false,
    close = true,
    description = 'Stone Hatchet'
},
['WEAPON_CANDYCANE'] = {
    label = 'Candy Cane',
    weight = 200,
    stack = false,
    close = true,
    description = 'Candy Cane'
},
['WEAPON_UNARMED'] = {
    label = 'Fists',
    weight = 0,
    stack = false,
    close = true,
    description = 'Fists'
},

-- Spezial
['WEAPON_PETROLCAN'] = {
    label = 'Jerry Can',
    weight = 12000,
    stack = false,
    close = true,
    description = 'Jerry Can'
},
['WEAPON_HAZARDCAN'] = {
    label = 'Hazard Can',
    weight = 12000,
    stack = false,
    close = true,
    description = 'Hazard Can'
},
['WEAPON_FIREEXTINGUISHER'] = {
    label = 'Fire Extinguisher',
    weight = 8000,
    stack = false,
    close = true,
    description = 'Fire Extinguisher'
},
['WEAPON_PARACHUTE'] = {
    label = 'Parachute',
    weight = 8000,
    stack = false,
    close = true,
    description = 'Parachute'
},
['WEAPON_FERTILIZERCAN'] = {
    label = 'Fertilizer Can',
    weight = 12000,
    stack = false,
    close = true,
    description = 'Fertilizer Can'
},

-- Items
['ammo_pistol'] = {
    label = 'Pistolen Munition',
    weight = 100,
    stack = true,
    close = true,
    description = 'Pistolen Munition'
},
['ammo_smg'] = {
    label = 'SMG Munition',
    weight = 120,
    stack = true,
    close = true,
    description = 'SMG Munition'
},
['ammo_rifle'] = {
    label = 'Gewehr Munition',
    weight = 150,
    stack = true,
    close = true,
    description = 'Gewehr Munition'
},
['ammo_shotgun'] = {
    label = 'Schrotflinte Munition',
    weight = 200,
    stack = true,
    close = true,
    description = 'Schrotflinte Munition'
},
['ammo_sniper'] = {
    label = 'Scharfschützen Munition',
    weight = 250,
    stack = true,
    close = true,
    description = 'Scharfschützen Munition'
},
['ammo_mg'] = {
    label = 'MG Munition',
    weight = 180,
    stack = true,
    close = true,
    description = 'MG Munition'
},
['ammo_rocket'] = {
    label = 'Raketen',
    weight = 5000,
    stack = false,
    close = true,
    description = 'Raketen'
},
['ammo_grenade'] = {
    label = 'Granaten',
    weight = 350,
    stack = true,
    close = true,
    description = 'Granaten'
},
['ammo_50cal'] = {
    label = '.50 Cal Munition',
    weight = 300,
    stack = true,
    close = true,
    description = '.50 Cal Munition'
},
['ammo_armor_piercing'] = {
    label = 'Panzerbrechende Munition',
    weight = 400,
    stack = true,
    close = true,
    description = 'Panzerbrechende Munition'
},
-- Waffenzubehör
['weapon_flashlight'] = {
    label = 'Taschenlampe Aufsatz',
    weight = 50,
    stack = true,
    close = true,
    description = 'Taschenlampe Aufsatz'
},
['weapon_scope'] = {
    label = 'Zielfernrohr',
    weight = 200,
    stack = true,
    close = true,
    description = 'Zielfernrohr'
},
['weapon_suppressor'] = {
    label = 'Schalldämpfer',
    weight = 300,
    stack = true,
    close = true,
    description = 'Schalldämpfer'
},
['weapon_grip'] = {
    label = 'Griff',
    weight = 100,
    stack = true,
    close = true,
    description = 'Griff'
},
['weapon_extendedmag'] = {
    label = 'Erweitertes Magazin',
    weight = 150,
    stack = true,
    close = true,
    description = 'Erweitertes Magazin'
},
['weapon_luxuryfinish'] = {
    label = 'Luxus Waffenskin',
    weight = 500,
    stack = false,
    close = true,
    description = 'Luxus Waffenskin'
},
['weapon_tacticalfinish'] = {
    label = 'Taktischer Waffenskin',
    weight = 400,
    stack = false,
    close = true,
    description = 'Taktischer Waffenskin'
},
['bandage'] = {
    label = 'Verband',
    weight = 115,
    stack = true,
    close = true,
    description = 'Verband'
},
['medkit'] = {
    label = 'Erste-Hilfe-Kasten',
    weight = 450,
    stack = true,
    close = true,
    description = 'Erste-Hilfe-Kasten'
},
['painkiller'] = {
    label = 'Schmerzmittel',
    weight = 80,
    stack = true,
    close = true,
    description = 'Schmerzmittel'
},
['adrenaline'] = {
    label = 'Adrenalin',
    weight = 200,
    stack = false,
    close = true,
    description = 'Adrenalin'
},
['water'] = {
    label = 'Wasser',
    weight = 500,
    stack = true,
    close = true,
    description = 'Wasser'
},
['bread'] = {
    label = 'Brot',
    weight = 150,
    stack = true,
    close = true,
    description = 'Brot'
},
['sandwich'] = {
    label = 'Sandwich',
    weight = 200,
    stack = true,
    close = true,
    description = 'Sandwich'
},
['burger'] = {
    label = 'Burger',
    weight = 220,
    stack = true,
    close = true,
    description = 'Burger'
},
['cola'] = {
    label = 'Cola',
    weight = 350,
    stack = true,
    close = true,
    description = 'Cola'
},
['coffee'] = {
    label = 'Kaffee',
    weight = 300,
    stack = true,
    close = true,
    description = 'Kaffee'
},
['phone'] = {
    label = 'Telefon',
    weight = 190,
    stack = false,
    close = true,
    description = 'Telefon'
},
['radio'] = {
    label = 'Funkgerät',
    weight = 200,
    stack = false,
    close = true,
    description = 'Funkgerät'
},
['lockpick'] = {
    label = 'Dietrich',
    weight = 50,
    stack = true,
    close = true,
    description = 'Dietrich'
},
['repairkit'] = {
    label = 'Reparaturkit',
    weight = 2500,
    stack = true,
    close = true,
    description = 'Reparaturkit'
},
['binoculars'] = {
    label = 'Fernglas',
    weight = 400,
    stack = false,
    close = true,
    description = 'Fernglas'
},
['flashlight'] = {
    label = 'Taschenlampe',
    weight = 125,
    stack = false,
    close = true,
    description = 'Taschenlampe'
},
['armor'] = {
    label = 'Schutzweste',
    weight = 3000,
    stack = false,
    close = true,
    description = 'Schutzweste'
},
['helmet'] = {
    label = 'Helm',
    weight = 1500,
    stack = false,
    close = true,
    description = 'Helm'
},
['gasmask'] = {
    label = 'Gasmaske',
    weight = 800,
    stack = false,
    close = true,
    description = 'Gasmaske'
},
['parachute'] = {
    label = 'Fallschirm',
    weight = 8000,
    stack = false,
    close = true,
    description = 'Fallschirm'
},
['jerrycan'] = {
    label = 'Benzinkanister',
    weight = 12000,
    stack = false,
    close = true,
    description = 'Benzinkanister'
},
['fireextinguisher'] = {
    label = 'Feuerlöscher',
    weight = 8000,
    stack = false,
    close = true,
    description = 'Feuerlöscher'
},
['rope'] = {
    label = 'Seil',
    weight = 500,
    stack = true,
    close = true,
    description = 'Seil'
},
['handcuffs'] = {
    label = 'Handschellen',
    weight = 200,
    stack = true,
    close = true,
    description = 'Handschellen'
},

-- Waffen als Items (Pistolen)
['weapon_pistol'] = {
    label = 'Pistol (Item)',
    weight = 970,
    stack = false,
    close = true,
    description = 'Pistol (Item)'
},
['weapon_pistol_mk2'] = {
    label = 'Pistol Mk II (Item)',
    weight = 970,
    stack = false,
    close = true,
    description = 'Pistol Mk II (Item)'
},
['weapon_combatpistol'] = {
    label = 'Combat Pistol (Item)',
    weight = 970,
    stack = false,
    close = true,
    description = 'Combat Pistol (Item)'
},
['weapon_appistol'] = {
    label = 'AP Pistol (Item)',
    weight = 900,
    stack = false,
    close = true,
    description = 'AP Pistol (Item)'
},
['weapon_pistol50'] = {
    label = 'Pistol .50 (Item)',
    weight = 1100,
    stack = false,
    close = true,
    description = 'Pistol .50 (Item)'
},
['weapon_snspistol'] = {
    label = 'SNS Pistol (Item)',
    weight = 465,
    stack = false,
    close = true,
    description = 'SNS Pistol (Item)'
},
['weapon_heavypistol'] = {
    label = 'Heavy Pistol (Item)',
    weight = 1050,
    stack = false,
    close = true,
    description = 'Heavy Pistol (Item)'
},
['weapon_vintagepistol'] = {
    label = 'Vintage Pistol (Item)',
    weight = 900,
    stack = false,
    close = true,
    description = 'Vintage Pistol (Item)'
},
['weapon_revolver'] = {
    label = 'Heavy Revolver (Item)',
    weight = 1100,
    stack = false,
    close = true,
    description = 'Heavy Revolver (Item)'
},
['weapon_revolver_mk2'] = {
    label = 'Heavy Revolver Mk II (Item)',
    weight = 1100,
    stack = false,
    close = true,
    description = 'Heavy Revolver Mk II (Item)'
},

-- Waffen als Items (SMGs)
['weapon_microsmg'] = {
    label = 'Micro SMG (Item)',
    weight = 1800,
    stack = false,
    close = true,
    description = 'Micro SMG (Item)'
},
['weapon_smg'] = {
    label = 'SMG (Item)',
    weight = 3100,
    stack = false,
    close = true,
    description = 'SMG (Item)'
},
['weapon_smg_mk2'] = {
    label = 'SMG Mk II (Item)',
    weight = 3100,
    stack = false,
    close = true,
    description = 'SMG Mk II (Item)'
},
['weapon_assaultsmg'] = {
    label = 'Assault SMG (Item)',
    weight = 2900,
    stack = false,
    close = true,
    description = 'Assault SMG (Item)'
},
['weapon_combatpdw'] = {
    label = 'Combat PDW (Item)',
    weight = 2700,
    stack = false,
    close = true,
    description = 'Combat PDW (Item)'
},
['weapon_machinepistol'] = {
    label = 'Machine Pistol (Item)',
    weight = 1100,
    stack = false,
    close = true,
    description = 'Machine Pistol (Item)'
},
['weapon_minismg'] = {
    label = 'Mini SMG (Item)',
    weight = 2300,
    stack = false,
    close = true,
    description = 'Mini SMG (Item)'
},
['weapon_tecpistol'] = {
    label = 'Tactical SMG (Item)',
    weight = 2500,
    stack = false,
    close = true,
    description = 'Tactical SMG (Item)'
},

-- Waffen als Items (Schrotflinten)
['weapon_pumpshotgun'] = {
    label = 'Pump Shotgun (Item)',
    weight = 3400,
    stack = false,
    close = true,
    description = 'Pump Shotgun (Item)'
},
['weapon_pumpshotgun_mk2'] = {
    label = 'Pump Shotgun Mk II (Item)',
    weight = 3400,
    stack = false,
    close = true,
    description = 'Pump Shotgun Mk II (Item)'
},
['weapon_sawnoffshotgun'] = {
    label = 'Sawed-Off Shotgun (Item)',
    weight = 2700,
    stack = false,
    close = true,
    description = 'Sawed-Off Shotgun (Item)'
},
['weapon_assaultshotgun'] = {
    label = 'Assault Shotgun (Item)',
    weight = 3500,
    stack = false,
    close = true,
    description = 'Assault Shotgun (Item)'
},
['weapon_bullpupshotgun'] = {
    label = 'Bullpup Shotgun (Item)',
    weight = 3100,
    stack = false,
    close = true,
    description = 'Bullpup Shotgun (Item)'
},
['weapon_heavyshotgun'] = {
    label = 'Heavy Shotgun (Item)',
    weight = 3600,
    stack = false,
    close = true,
    description = 'Heavy Shotgun (Item)'
},
['weapon_dbshotgun'] = {
    label = 'Double Barrel Shotgun (Item)',
    weight = 3000,
    stack = false,
    close = true,
    description = 'Double Barrel Shotgun (Item)'
},
['weapon_combatshotgun'] = {
    label = 'Combat Shotgun (Item)',
    weight = 3900,
    stack = false,
    close = true,
    description = 'Combat Shotgun (Item)'
},

-- Waffen als Items (Sturmgewehre)
['weapon_assaultrifle'] = {
    label = 'Assault Rifle (Item)',
    weight = 4500,
    stack = false,
    close = true,
    description = 'Assault Rifle (Item)'
},
['weapon_assaultrifle_mk2'] = {
    label = 'Assault Rifle Mk II (Item)',
    weight = 4500,
    stack = false,
    close = true,
    description = 'Assault Rifle Mk II (Item)'
},
['weapon_carbinerifle'] = {
    label = 'Carbine Rifle (Item)',
    weight = 3900,
    stack = false,
    close = true,
    description = 'Carbine Rifle (Item)'
},
['weapon_carbinerifle_mk2'] = {
    label = 'Carbine Rifle Mk II (Item)',
    weight = 3900,
    stack = false,
    close = true,
    description = 'Carbine Rifle Mk II (Item)'
},
['weapon_advancedrifle'] = {
    label = 'Advanced Rifle (Item)',
    weight = 4100,
    stack = false,
    close = true,
    description = 'Advanced Rifle (Item)'
},
['weapon_specialcarbine'] = {
    label = 'Special Carbine (Item)',
    weight = 3800,
    stack = false,
    close = true,
    description = 'Special Carbine (Item)'
},
['weapon_specialcarbine_mk2'] = {
    label = 'Special Carbine Mk II (Item)',
    weight = 3800,
    stack = false,
    close = true,
    description = 'Special Carbine Mk II (Item)'
},
['weapon_bullpuprifle'] = {
    label = 'Bullpup Rifle (Item)',
    weight = 3700,
    stack = false,
    close = true,
    description = 'Bullpup Rifle (Item)'
},
['weapon_bullpuprifle_mk2'] = {
    label = 'Bullpup Rifle Mk II (Item)',
    weight = 3700,
    stack = false,
    close = true,
    description = 'Bullpup Rifle Mk II (Item)'
},
['weapon_compactrifle'] = {
    label = 'Compact Rifle (Item)',
    weight = 3600,
    stack = false,
    close = true,
    description = 'Compact Rifle (Item)'
},
['weapon_militaryrifle'] = {
    label = 'Military Rifle (Item)',
    weight = 4300,
    stack = false,
    close = true,
    description = 'Military Rifle (Item)'
},
['weapon_heavyrifle'] = {
    label = 'Heavy Rifle (Item)',
    weight = 4200,
    stack = false,
    close = true,
    description = 'Heavy Rifle (Item)'
},
['weapon_tacticalrifle'] = {
    label = 'Tactical Rifle (Item)',
    weight = 4000,
    stack = false,
    close = true,
    description = 'Tactical Rifle (Item)'
},
['weapon_battlerifle'] = {
    label = 'Battle Rifle (Item)',
    weight = 4400,
    stack = false,
    close = true,
    description = 'Battle Rifle (Item)'
},

-- Waffen als Items (Scharfschützengewehre)
['weapon_sniperrifle'] = {
    label = 'Sniper Rifle (Item)',
    weight = 5500,
    stack = false,
    close = true,
    description = 'Sniper Rifle (Item)'
},
['weapon_heavysniper'] = {
    label = 'Heavy Sniper (Item)',
    weight = 7000,
    stack = false,
    close = true,
    description = 'Heavy Sniper (Item)'
},
['weapon_heavysniper_mk2'] = {
    label = 'Heavy Sniper Mk II (Item)',
    weight = 7000,
    stack = false,
    close = true,
    description = 'Heavy Sniper Mk II (Item)'
},
['weapon_marksmanrifle'] = {
    label = 'Marksman Rifle (Item)',
    weight = 4500,
    stack = false,
    close = true,
    description = 'Marksman Rifle (Item)'
},
['weapon_marksmanrifle_mk2'] = {
    label = 'Marksman Rifle Mk II (Item)',
    weight = 4500,
    stack = false,
    close = true,
    description = 'Marksman Rifle Mk II (Item)'
},
['weapon_precisionrifle'] = {
    label = 'Precision Rifle (Item)',
    weight = 5000,
    stack = false,
    close = true,
    description = 'Precision Rifle (Item)'
},

-- Waffen als Items (Schwere Waffen)
['weapon_rpg'] = {
    label = 'RPG (Item)',
    weight = 5000,
    stack = false,
    close = true,
    description = 'RPG (Item)'
},
['weapon_grenadelauncher'] = {
    label = 'Grenade Launcher (Item)',
    weight = 6000,
    stack = false,
    close = true,
    description = 'Grenade Launcher (Item)'
},
['weapon_minigun'] = {
    label = 'Minigun (Item)',
    weight = 38000,
    stack = false,
    close = true,
    description = 'Minigun (Item)'
},
['weapon_railgun'] = {
    label = 'Railgun (Item)',
    weight = 8000,
    stack = false,
    close = true,
    description = 'Railgun (Item)'
},
['weapon_hominglauncher'] = {
    label = 'Homing Launcher (Item)',
    weight = 7000,
    stack = false,
    close = true,
    description = 'Homing Launcher (Item)'
},

-- Waffen als Items (Nahkampf)
['weapon_knife'] = {
    label = 'Knife (Item)',
    weight = 300,
    stack = false,
    close = true,
    description = 'Knife (Item)'
},
['weapon_bat'] = {
    label = 'Baseball Bat (Item)',
    weight = 900,
    stack = false,
    close = true,
    description = 'Baseball Bat (Item)'
},
['weapon_crowbar'] = {
    label = 'Crowbar (Item)',
    weight = 1000,
    stack = false,
    close = true,
    description = 'Crowbar (Item)'
},
['weapon_machete'] = {
    label = 'Machete (Item)',
    weight = 1000,
    stack = false,
    close = true,
    description = 'Machete (Item)'
},
['weapon_switchblade'] = {
    label = 'Switchblade (Item)',
    weight = 300,
    stack = false,
    close = true,
    description = 'Switchblade (Item)'
},
['weapon_battleaxe'] = {
    label = 'Battle Axe (Item)',
    weight = 1200,
    stack = false,
    close = true,
    description = 'Battle Axe (Item)'
},

-- Wurfwaffen als Items
['weapon_grenade'] = {
    label = 'Grenade (Item)',
    weight = 350,
    stack = true,
    close = true,
    description = 'Grenade (Item)'
},
['weapon_molotov'] = {
    label = 'Molotov Cocktail (Item)',
    weight = 450,
    stack = true,
    close = true,
    description = 'Molotov Cocktail (Item)'
},
['weapon_stickybomb'] = {
    label = 'Sticky Bomb (Item)',
    weight = 450,
    stack = true,
    close = true,
    description = 'Sticky Bomb (Item)'
},
['weapon_proxmine'] = {
    label = 'Proximity Mine (Item)',
    weight = 500,
    stack = true,
    close = true,
    description = 'Proximity Mine (Item)'
},
['weapon_smokegrenade'] = {
    label = 'Smoke Grenade (Item)',
    weight = 350,
    stack = true,
    close = true,
    description = 'Smoke Grenade (Item)'
},
}
