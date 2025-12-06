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
    ["police"] = {
        label = "PMRJ",
        grades = {
            [0] = "Aluno SD",
            [1] = "Soldado",
            [2] = "Cabo",
            [3] = "3º Sargento",
            [4] = "2º Sargento",
            [5] = "1º Sargento",
            [6] = "3º Tenente",
            [7] = "2º Tenente",
            [8] = "1º Tenente",
            [9] = "Capitão",
            [10] = "Major",
            [11] = "Tenente-Coronel",
            [12] = "Coronel",
            [13] = "Corregedor Geral",
            [14] = "Comandante",
            [15] = "Comandante Geral",
        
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
    ["leo"] = {
        label = "PCRJ",
        grades = {
            [0] = "Aluno PCRJ",
            [1] = "Agente PCRJ",
            [2] = "Investigador DHCP",
            [3] = "Investigador DRACO",
            [4] = "INVESTIGADOR DRFRV",
            [5] = "Perito Criminal",
            [6] = "Perito Informatica",
            [7] = "Escrivão PCRJ",
            [8] = "Sub Delegado",
            [9] = "Delegado Titular",
            [10] = "Diretor Geral Da PCRJ",
        }
    }
}

-- Localizações dos armários
Config.LockerLocations = {
    {
        name = "BOPE HQ",
        coords = vec3(699.22, 252.42, 97.92),
        radius = 2.0,
        jobs = {"bope"}, 
        
    },
    {
        name = "PMRJ",
        coords = vec3(-2056.62, -446.08, 12.27),
        radius = 2.0,
        jobs = {"police"}, 
        
    },
    {
        name = "PMRJ 2",
        coords = vec3(-2049.81, -442.75, 4.89),
        radius = 2.0,
        jobs = {"police"}, 
        
    },
    {
        name = "PCRJ",
        coords = vec3(482.39, -995.86, 30.69),
        radius = 2.0,
        jobs = {"leo"}, 
        
    },
    {
        name = "PRF Norte",
        coords = vec3(2606.01, 5344.95, 47.6),
        radius = 2.0,
        jobs = {"prf1"}, 
      
    },
   
    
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
        name = "cuffs",
        label = "Algemas",
        icon = "handcuffs",
        description = "Algemas padrão para detenção",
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
        name       = "colete_police",
        label      = "Colete Tático",
        icon       = "vest",
        description= "Colete Tático",
        jobs       = {"bope", "police", "prf1", "leo"},
        minGrade   = 0,
        count      = 1
    },
    {
        name       = "spikestrip",
        label      = "Tapete de Espinhos",
        icon       = "road-spikes",
        description= "Usado para furar pneus em perseguições",
        jobs       = {"bope", "police", "prf1", "leo"},
        minGrade   = 1,
        count      = 1
    },
    {
        name       = "prop_police_barrier",
        label      = "Barreira Policial",
        icon       = "road-barrier",
        description= "Barreira Policial, usada para trancar ou sinalizar o caminho.",
        jobs       = {"bope", "police", "prf1", "leo"},
        minGrade   = 1,
        count      = 1
    },
    {
        name       = "prop_cone_large",
        label      = "Cone para Blitz",
        icon       = "caret-up",
        description= "Cone usado para blitz ou marcar um ponto de alerta.",
        jobs       = {"bope", "police", "prf1", "leo"},
        minGrade   = 1,
        count      = 1
    },
    {
        name       = "police_stormram",
        label      = "Ferramentas de Arrombamento",
        icon       = "wrench",
        description= "Ferramentas para operações táticas",
        jobs       = {"bope", "police", "leo"},
        minGrade   = 2,
        count      = 1
    },
    {
        name       = "zipties",
        label      = "Abraçadeiras",
        icon       = "link",
        description= "Para contenção temporária",
        jobs       = {"bope", "police", "prf1", "leo"},
        minGrade   = 0,
        count      = 3
    },
    {
        name       = "WEAPON_FLASHLIGHT",
        label      = "Lanterna",
        icon       = "flashlight",
        description= "Lanterna",
        jobs       = {"bope", "police", "prf1", "leo"},
        minGrade   = 3
    },

}


Config.Weapons = {
    -- Armas para todos os policiais
    {
        name       = "WEAPON_PISTOL",
        label      = "Pistola Padrão",
        icon       = "gun",
        description= "Pistola padrão da corporação",
        ammo       = "ammo-9",
        ammoAmount = 3,
        jobs       = {"bope", "police", "prf1", "leo"},
        minGrade   = 0
    },
    {
        name       = "W_PI_STUNG",
        label      = "Taser",
        icon       = "gun",
        description= "Arma de choque não letal",
        jobs       = {"bope", "police", "prf1", "leo"},
        minGrade   = 0
    },
    {
        name       = "WEAPON_NIGHTSTICK",
        label      = "Cassetete",
        icon       = "gear",
        description= "Cassetete padrão",
        jobs       = {"bope", "police", "prf1", "leo"},
        minGrade   = 0
    },
    {
        name       = "WEAPON_COMBATPISTOL",
        label      = "Pistola de Combate",
        icon       = "pistol",
        description= "Pistola tática avançada",
        ammo       = "ammo-9",
        ammoAmount = 3,
        jobs       = {"bope", "police", "prf1", "leo"},
        minGrade   = 1
    },
    {
        name       = "WEAPON_SMG",
        label      = "Submetralhadora",
        icon       = "smg",
        description= "Submetralhadora tática",
        ammo       = "ammo-9",
        ammoAmount = 3,
        jobs       = {"bope", "police", "prf1", "leo"},
        minGrade   = 2
    },
    {
        name       = "WEAPON_PUMPSHOTGUN",
        label      = "Escopeta",
        icon       = "shotgun",
        description= "Escopeta calibre 12",
        ammo       = "ammo-shotgun",
        ammoAmount = 2,
        jobs       = {"bope", "police", "prf1", "leo"},
        minGrade   = 2
    },
    {
        name       = "WEAPON_CARBINERIFLE",
        label      = "Fuzil Tático",
        icon       = "rifle",
        description= "Fuzil de assalto tático",
        ammo       = "ammo-rifle",
        ammoAmount = 3,
        jobs       = {"bope", "police"},
        minGrade   = 3
    },
    {
        name       = "WEAPON_HEAVYSNIPER",
        label      = "Rifle de Precisão",
        icon       = "sniper-rifle",
        description= "Rifle para operações especiais",
        ammo       = "ammo-heavysniper",
        ammoAmount = 2,
        jobs       = {"bope"},
        minGrade   = 4
    },
   
    {
        name       = "WEAPON_GRENADE",
        label      = "Granada Explosiva",
        icon       = "grenade",
        description= "Granada Explosiva",
        jobs       = {"bope", "police", "prf1", "leo"},
        minGrade   = 2
    },
    {
        name       = "WEAPON_TEARGAS",
        label      = "Gás",
        icon       = "gas-mask",
        description= "Gás lacrimogêneo",
        jobs       = {"bope", "police", "prf1", "leo"},
        minGrade   = 2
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
    },
    ["ammo-heavysniper"] = {
        label = "Munição de Rifle de Precisão",
        count = 5
    }
}

-- Esta configuração habilita o cooldown entre a retirada de itens para evitar spam
Config.ItemCooldown = 10 * 60 * 1000 -- 10 minutos em milissegundos

-- Modo de depuração para testes
Config.Debug = false