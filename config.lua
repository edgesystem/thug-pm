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
        description = "Rádio para comunicação policial",
        count = 1
    },
    {
        name = "handcuffs",
        label = "Algemas",
        icon = "handcuffs",
        description = "Algemas padrão para detenção",
        count = 1
    },
    {
        name = "flashlight",
        label = "Lanterna",
        icon = "flashlight",
        description = "Lanterna tática policial",
        count = 1
    },
    {
        name = "handcuffkey",
        label = "Chave de Algemas",
        icon = "key",
        description = "Chave para abrir algemas",
        count = 1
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
        minGrade = 0,
        count = 1
    },
    {
        name = "medikit",
        label = "Kit Médico",
        icon = "kit-medical",
        description = "Kit de primeiros socorros",
        jobs = {"bope", "tatico", "prf1", "prf2"},
        minGrade = 0,
        count = 1
    },
    {
        name = "spikestrip",
        label = "Tapete de Espinhos",
        icon = "road-spikes",
        description = "Usado para furar pneus em perseguições",
        jobs = {"bope", "tatico", "prf1", "prf2"},
        minGrade = 1,
        count = 1
    },
    {
        name = "breaching_charge",
        label = "Ferramentas de Arrombamento",
        icon = "tools",
        description = "Ferramentas para operações táticas",
        jobs = {"bope", "tatico", "prf2"},
        minGrade = 2,
        count = 1
    },
    {
        name = "ziptie",
        label = "Abraçadeiras",
        icon = "zip-tie",
        description = "Para contenção temporária",
        jobs = {"bope", "tatico", "prf1", "prf2"},
        minGrade = 0,
        count = 3
    },
    {
        name = "bodycam",
        label = "Câmera Corporal",
        icon = "camera",
        description = "Câmera para registro de ocorrências",
        jobs = {"bope", "tatico", "prf1", "prf2"},
        minGrade = 0,
        count = 1
    }
}

-- Configuração de armas com mapeamento correto para ox_inventory
Config.Weapons = {
    -- Armas para todos os policiais
    {
        name = "WEAPON_PISTOL",
        label = "Pistola Padrão",
        icon = "gun",
        description = "Pistola padrão da corporação",
        ammo = "ammo-9",
        ammoAmount = 3,
        jobs = {"bope", "tatico", "prf1", "prf2"},
        minGrade = 0
    },
    {
        name = "WEAPON_STUNGUN",
        label = "Taser",
        icon = "bolt",
        description = "Arma de choque não letal",
        jobs = {"bope", "tatico", "prf1", "prf2"},
        minGrade = 0
    },
    {
        name = "WEAPON_NIGHTSTICK",
        label = "Cassetete",
        icon = "baton",
        description = "Cassetete padrão",
        jobs = {"bope", "tatico", "prf1", "prf2"},
        minGrade = 0
    },
    
    -- Armas para policiais de patente média
    {
        name = "WEAPON_COMBATPISTOL",
        label = "Pistola de Combate",
        icon = "gun",
        description = "Pistola tática avançada",
        ammo = "ammo-9",
        ammoAmount = 3,
        jobs = {"bope", "tatico", "prf1", "prf2"},
        minGrade = 1
    },
    {
        name = "WEAPON_SMG",
        label = "Submetralhadora",
        icon = "gun",
        description = "Submetralhadora tática",
        ammo = "ammo-9",
        ammoAmount = 3,
        jobs = {"bope", "tatico", "prf1", "prf2"},
        minGrade = 2
    },
    {
        name = "WEAPON_PUMPSHOTGUN",
        label = "Escopeta",
        icon = "gun",
        description = "Escopeta calibre 12",
        ammo = "ammo-shotgun",
        ammoAmount = 2,
        jobs = {"bope", "tatico", "prf1", "prf2"},
        minGrade = 2
    },
    
    -- Armas para policiais de alta patente
    {
        name = "WEAPON_CARBINERIFLE",
        label = "Fuzil Tático",
        icon = "gun",
        description = "Fuzil de assalto tático",
        ammo = "ammo-rifle",
        ammoAmount = 3,
        jobs = {"bope", "tatico", "prf2"},
        minGrade = 3
    },
    {
        name = "WEAPON_SNIPERRIFLE",
        label = "Rifle de Precisão",
        icon = "gun",
        description = "Rifle para operações especiais",
        ammo = "ammo-sniper",
        ammoAmount = 2,
        jobs = {"bope", "prf2"},
        minGrade = 4
    },
    
    -- Equipamentos táticos
    {
        name = "WEAPON_FLASHBANG",
        label = "Granada de Luz",
        icon = "bomb",
        description = "Granada de efeito moral",
        jobs = {"bope", "tatico"},
        minGrade = 3
    },
    {
        name = "WEAPON_SMOKEGRENADE",
        label = "Granada de Fumaça",
        icon = "bomb",
        description = "Granada de fumaça tática",
        jobs = {"bope", "tatico", "prf2"},
        minGrade = 2
    }
}

-- Mapeamento de munições para ox_inventory
Config.AmmoTypes = {
    ["ammo-9"] = {
        label = "Munição 9mm",
        count = 30,
    },
    ["ammo-rifle"] = {
        label = "Munição de Fuzil",
        count = 30,
    },
    ["ammo-shotgun"] = {
        label = "Munição de Escopeta",
        count = 15,
    },
    ["ammo-sniper"] = {
        label = "Munição de Precisão",
        count = 10,
    }
}

-- Esta configuração habilita o cooldown entre a retirada de itens para evitar spam
Config.ItemCooldown = 10 * 60 * 1000 -- 10 minutos em milissegundos

-- Modo de depuração para testes
Config.Debug = false