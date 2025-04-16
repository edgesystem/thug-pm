Config = {}

-- Configuração de cargos policiais
Config.PoliceJobs = {
    ["bope"] = {
        label = "BOPE",
        grades = {
            [0] = "Recruta",
            [1] = "Soldado",
            [2] = "Cabo",
            [3] = "Sargento",
            [4] = "Tenente",
            [5] = "Capitão"
        }
    },
    ["tatico"] = {
        label = "Tático",
        grades = {
            [0] = "Recruta",
            [1] = "Soldado",
            [2] = "Cabo",
            [3] = "Sargento",
            [4] = "Tenente",
            [5] = "Capitão"
        }
    },
    ["prf1"] = {
        label = "PRF Júnior",
        grades = {
            [0] = "Estagiário",
            [1] = "Agente",
            [2] = "Agente Sênior",
            [3] = "Inspetor"
        }
    },
    ["prf2"] = {
        label = "PRF Sênior",
        grades = {
            [0] = "Inspetor Chefe",
            [1] = "Superintendente",
            [2] = "Diretor"
        }
    }
}

-- Localizações dos armários
Config.LockerLocations = {
    {
        name = "BOPE HQ",
        coords = vec3(-421.27, 1088.26, 327.68),
        radius = 2.0,
        jobs = {"bope"}, -- Apenas BOPE pode acessar este armário
        blip = {
            sprite = 110,
            color = 38,
            scale = 0.7,
            label = "Armário BOPE"
        }
    },
    {
        name = "PRF Norte",
        coords = vec3(2606.01, 5344.95, 47.6),
        radius = 2.0,
        jobs = {"prf1", "prf2"}, -- Apenas PRF pode acessar este armário
        blip = {
            sprite = 110,
            color = 38,
            scale = 0.7,
            label = "Armário PRF Norte"
        }
    },
    {
        name = "Tático HQ",
        coords = vec3(1796.84, 3599.44, 36.15),
        radius = 2.0,
        jobs = {"tatico"}, -- Apenas Tático pode acessar este armário
        blip = {
            sprite = 110,
            color = 38,
            scale = 0.7,
            label = "Armário Tático"
        }
    },
    {
        name = "PRF Aeroporto",
        coords = vec3(-952.37, -2092.34, 9.73),
        radius = 2.0,
        jobs = {"prf1", "prf2"}, -- Apenas PRF pode acessar este armário
        blip = {
            sprite = 110,
            color = 38,
            scale = 0.7,
            label = "Armário PRF Aeroporto"
        }
    }
}

-- Configuração de equipamentos padrão
Config.StandardEquipment = {
    {
        name = "radio",
        label = "Rádio Policial",
        icon = "walkie-talkie",
        description = "Rádio para comunicação policial"
    },
    {
        name = "handcuffs",
        label = "Algemas",
        icon = "handcuffs",
        description = "Algemas padrão para detenção"
    },
    {
        name = "flashlight",
        label = "Lanterna",
        icon = "flashlight",
        description = "Lanterna tática policial"
    },
    {
        name = "handcuffkey",
        label = "Chave de Algemas",
        icon = "key",
        description = "Chave para abrir algemas"
    }
}

-- Configuração de equipamentos especiais
Config.SpecialEquipment = {
    {
        name = "armor",
        label = "Colete Balístico",
        icon = "vest",
        description = "Colete balístico padrão",
        jobs = {"bope", "tatico", "prf1", "prf2"},
        minGrade = 0
    },
    {
        name = "firstaid",
        label = "Kit Médico",
        icon = "kit-medical",
        description = "Kit de primeiros socorros",
        jobs = {"bope", "tatico", "prf1", "prf2"},
        minGrade = 0
    },
    {
        name = "spikestrip",
        label = "Tapete de Espinhos",
        icon = "road-spikes",
        description = "Usado para furar pneus em perseguições",
        jobs = {"bope", "tatico", "prf1", "prf2"},
        minGrade = 1
    },
    {
        name = "breaching_tools",
        label = "Ferramentas de Arrombamento",
        icon = "tools",
        description = "Ferramentas para operações táticas",
        jobs = {"bope", "tatico", "prf2"},
        minGrade = 2
    },
    {
        name = "zipties",
        label = "Abraçadeiras",
        icon = "zip-tie",
        description = "Para contenção temporária",
        jobs = {"bope", "tatico", "prf1", "prf2"},
        minGrade = 0
    },
    {
        name = "bodycam",
        label = "Câmera Corporal",
        icon = "camera",
        description = "Câmera para registro de ocorrências",
        jobs = {"bope", "tatico", "prf1", "prf2"},
        minGrade = 0
    }
}

-- Configuração de armas
Config.Weapons = {
    -- Armas para todos os policiais
    {
        name = "weapon_pistol",
        label = "Pistola Padrão",
        icon = "gun",
        description = "Pistola padrão da corporação",
        ammo = "ammo_pistol",
        ammoAmount = 3,
        jobs = {"bope", "tatico", "prf1", "prf2"},
        minGrade = 0
    },
    {
        name = "weapon_stungun",
        label = "Taser",
        icon = "bolt",
        description = "Arma de choque não letal",
        jobs = {"bope", "tatico", "prf1", "prf2"},
        minGrade = 0
    },
    {
        name = "weapon_nightstick",
        label = "Cassetete",
        icon = "baton",
        description = "Cassetete padrão",
        jobs = {"bope", "tatico", "prf1", "prf2"},
        minGrade = 0
    },
    
    -- Armas para policiais de patente média
    {
        name = "weapon_combatpistol",
        label = "Pistola de Combate",
        icon = "gun",
        description = "Pistola tática avançada",
        ammo = "ammo_pistol",
        ammoAmount = 3,
        jobs = {"bope", "tatico", "prf1", "prf2"},
        minGrade = 1
    },
    {
        name = "weapon_smg",
        label = "Submetralhadora",
        icon = "gun",
        description = "Submetralhadora tática",
        ammo = "ammo_smg",
        ammoAmount = 3,
        jobs = {"bope", "tatico", "prf1", "prf2"},
        minGrade = 2
    },
    {
        name = "weapon_pumpshotgun",
        label = "Escopeta",
        icon = "gun",
        description = "Escopeta calibre 12",
        ammo = "ammo_shotgun",
        ammoAmount = 2,
        jobs = {"bope", "tatico", "prf1", "prf2"},
        minGrade = 2
    },
    
    -- Armas para policiais de alta patente
    {
        name = "weapon_carbinerifle",
        label = "Fuzil Tático",
        icon = "gun",
        description = "Fuzil de assalto tático",
        ammo = "ammo_rifle",
        ammoAmount = 3,
        jobs = {"bope", "tatico", "prf2"},
        minGrade = 3
    },
    {
        name = "weapon_sniperrifle",
        label = "Rifle de Precisão",
        icon = "gun",
        description = "Rifle para operações especiais",
        ammo = "ammo_sniper",
        ammoAmount = 2,
        jobs = {"bope", "prf2"},
        minGrade = 4
    },
    
    -- Equipamentos táticos
    {
        name = "weapon_flashbang",
        label = "Granada de Luz",
        icon = "bomb",
        description = "Granada de efeito moral",
        jobs = {"bope", "tatico"},
        minGrade = 3
    },
    {
        name = "weapon_smokegrenade",
        label = "Granada de Fumaça",
        icon = "bomb",
        description = "Granada de fumaça tática",
        jobs = {"bope", "tatico", "prf2"},
        minGrade = 2
    }
}