local QBCore = exports['qb-core']:GetCoreObject()
local PlayerData = {}
local PlayerJob = {}
local isNearLocker = false
local currentLocker = nil

-- Inicializa os dados do jogador quando o recurso é carregado
RegisterNetEvent('QBCore:Client:OnPlayerLoaded', function()
    PlayerData = QBCore.Functions.GetPlayerData()
    PlayerJob = PlayerData.job
end)

-- Atualiza o trabalho quando ele mudar
RegisterNetEvent('QBCore:Client:OnJobUpdate', function(JobInfo)
    PlayerJob = JobInfo
end)

-- Função para verificar se o jogador é um policial
local function IsPoliceOfficer()
    return Config.PoliceJobs[PlayerJob.name] ~= nil
end

-- Função para verificar se o jogador tem acesso a um item específico
local function HasAccess(item)
    if not IsPoliceOfficer() then return false end
    
    -- Verifica se o item tem restrições de trabalho
    if item.jobs then
        local hasJobAccess = false
        for _, job in pairs(item.jobs) do
            if PlayerJob.name == job then
                hasJobAccess = true
                break
            end
        end
        if not hasJobAccess then return false end
    end
    
    -- Verifica se o jogador tem a patente mínima necessária
    if item.minGrade and PlayerJob.grade.level < item.minGrade then return false end
    
    return true
end

-- Função para verificar se o jogador tem acesso a um armário específico
local function HasLockerAccess(locker)
    if not IsPoliceOfficer() then return false end
    
    -- Se não houver restrição de trabalho, qualquer policial pode acessar
    if not locker.jobs then return true end
    
    -- Verifica se o trabalho do jogador está na lista de trabalhos permitidos
    for _, job in ipairs(locker.jobs) do
        if PlayerJob.name == job then
            return true
        end
    end
    
    return false
end

-- Cria blips e markers para os locais dos armários policiais
CreateThread(function()
    for _, location in pairs(Config.LockerLocations) do
        -- Cria o blip para o local do armário policial
        local blip = AddBlipForCoord(location.coords.x, location.coords.y, location.coords.z)
        SetBlipSprite(blip, location.blip.sprite)
        SetBlipDisplay(blip, 4)
        SetBlipScale(blip, location.blip.scale)
        SetBlipColour(blip, location.blip.color)
        SetBlipAsShortRange(blip, true)
        BeginTextCommandSetBlipName("STRING")
        AddTextComponentString(location.blip.label)
        EndTextCommandSetBlipName(blip)
    end
end)

-- Thread para verificar proximidade com os armários
CreateThread(function()
    while true do
        local playerCoords = GetEntityCoords(PlayerPedId())
        local sleep = 1000
        isNearLocker = false
        currentLocker = nil
        
        for _, location in pairs(Config.LockerLocations) do
            local distance = #(playerCoords - location.coords)
            
            if distance < location.radius then
                sleep = 0
                
                if HasLockerAccess(location) then
                    isNearLocker = true
                    currentLocker = location
                    
                    -- Desenha o marker
                    DrawMarker(1, location.coords.x, location.coords.y, location.coords.z - 1.0, 
                        0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 
                        location.radius, location.radius, 1.0, 
                        0, 102, 204, 100, false, true, 2, false, nil, nil, false)
                    
                    -- Mostra a UI de interação
                    lib.showTextUI('[E] - Acessar Armário ' .. location.name, {
                        position = "right-center",
                        icon = 'shield-alt',
                        style = {
                            borderRadius = 4,
                            backgroundColor = '#1E3A8A',
                            color = 'white'
                        }
                    })
                    
                    -- Verifica se o jogador pressionou E
                    if IsControlJustReleased(0, 38) then
                        OpenPoliceLocker(location)
                    end
                    
                    break
                end
            end
        end
        
        if not isNearLocker then
            lib.hideTextUI()
        end
        
        Wait(sleep)
    end
end)

-- Comando para teleportar para o armário policial mais próximo (apenas para testes)
if Config.Debug then
    RegisterCommand('armariopolicial', function()
        if IsPoliceOfficer() then
            local playerCoords = GetEntityCoords(PlayerPedId())
            local closestDistance = 1000000
            local closestLocation = nil
            
            for _, location in pairs(Config.LockerLocations) do
                if HasLockerAccess(location) then
                    local distance = #(playerCoords - location.coords)
                    if distance < closestDistance then
                        closestDistance = distance
                        closestLocation = location
                    end
                end
            end
            
            if closestLocation then
                SetEntityCoords(PlayerPedId(), closestLocation.coords.x, closestLocation.coords.y, closestLocation.coords.z, false, false, false, false)
                lib.notify({
                    title = 'Armário Policial',
                    description = 'Teleportado para o armário ' .. closestLocation.name,
                    type = 'success',
                    icon = 'shield-alt'
                })
            else
                lib.notify({
                    title = 'Armário Policial',
                    description = 'Não encontramos nenhum armário acessível para você',
                    type = 'error',
                    icon = 'shield-alt'
                })
            end
        else
            lib.notify({
                title = 'Armário Policial',
                description = 'Você não está autorizado a usar este comando',
                type = 'error',
                icon = 'shield-alt'
            })
        end
    end, false)

    -- Registro da sugestão para o comando
    TriggerEvent('chat:addSuggestion', '/armariopolicial', 'Teleportar para o armário policial mais próximo', {})
end

-- Função para abrir o menu do armário policial
function OpenPoliceLocker(location)
    local jobLabel = Config.PoliceJobs[PlayerJob.name].label
    local gradeLabel = Config.PoliceJobs[PlayerJob.name].grades[PlayerJob.grade.level]
    
    local options = {
        {
            title = 'Equipamento Padrão',
            description = 'Obter equipamento básico policial',
            icon = 'shield-alt',
            onSelect = function()
                local loadingBar = lib.progressBar({
                    duration = 2000,
                    label = 'Coletando equipamento padrão...',
                    useWhileDead = false,
                    canCancel = true,
                    disable = {
                        car = true,
                    },
                    anim = {
                        dict = 'anim@amb@clubhouse@tutorial@bkr_tut_ig3@',
                        clip = 'machinic_loop_mechandplayer'
                    },
                })

                if loadingBar then
                    TriggerServerEvent('police-locker:server:getStandardEquipment')
                end
            end,
        },
        {
            title = 'Armamento',
            description = 'Acessar o armamento policial',
            icon = 'gun',
            onSelect = function()
                OpenWeaponsMenu()
            end,
        },
        {
            title = 'Equipamentos Especiais',
            description = 'Acessar equipamentos especiais',
            icon = 'toolbox',
            onSelect = function()
                OpenSpecialEquipmentMenu()
            end,
        }
    }
    
    lib.registerContext({
        id = 'police_locker_menu',
        title = 'Armário Policial - ' .. location.name,
        options = options,
        metadata = {
            {label = 'Corporação', value = jobLabel},
            {label = 'Patente', value = gradeLabel}
        }
    })
    
    lib.showContext('police_locker_menu')
end

-- Função para abrir o menu de armas
function OpenWeaponsMenu()
    local options = {}
    
    -- Agrupa as armas por categoria
    local categories = {
        {title = "Armas de Mão", items = {}},
        {title = "Armas Táticas", items = {}},
        {title = "Armas Especiais", items = {}}
    }
    
    -- Classifica as armas nas categorias
    for _, weapon in ipairs(Config.Weapons) do
        if HasAccess(weapon) then
            if string.find(weapon.name, "PISTOL") or string.find(weapon.name, "STUNGUN") or string.find(weapon.name, "NIGHTSTICK") then
                table.insert(categories[1].items, weapon)
            elseif string.find(weapon.name, "SMG") or string.find(weapon.name, "SHOTGUN") then
                table.insert(categories[2].items, weapon)
            else
                table.insert(categories[3].items, weapon)
            end
        end
    end
    
    -- Cria as opções do menu para cada categoria
    for _, category in ipairs(categories) do
        if #category.items > 0 then
            local categoryOptions = {}
            
            for _, weapon in ipairs(category.items) do
                local ammoInfo = ""
                if weapon.ammo then
                    local ammoLabel = Config.AmmoTypes[weapon.ammo] and Config.AmmoTypes[weapon.ammo].label or weapon.ammo
                    ammoInfo = weapon.ammoAmount .. "x " .. ammoLabel
                end
                
                table.insert(categoryOptions, {
                    title = weapon.label,
                    description = weapon.description,
                    icon = weapon.icon,
                    metadata = weapon.ammo and {
                        {label = 'Munição', value = ammoInfo}
                    } or nil,
                    onSelect = function()
                        local loadingBar = lib.progressBar({
                            duration = 2000,
                            label = 'Coletando ' .. weapon.label .. '...',
                            useWhileDead = false,
                            canCancel = true,
                            disable = {
                                car = true,
                            },
                            anim = {
                                dict = 'anim@amb@clubhouse@tutorial@bkr_tut_ig3@',
                                clip = 'machinic_loop_mechandplayer'
                            },
                        })

                        if loadingBar then
                            TriggerServerEvent('police-locker:server:getWeapon', weapon.name, weapon.ammo, weapon.ammoAmount)
                        end
                    end
                })
            end
            
            table.insert(options, {
                title = category.title,
                description = 'Acessar ' .. category.title,
                icon = 'gun',
                menu = 'weapons_' .. category.title:gsub(" ", "_"):lower(),
                metadata = {
                    {label = 'Itens Disponíveis', value = #category.items}
                }
            })
            
            lib.registerContext({
                id = 'weapons_' .. category.title:gsub(" ", "_"):lower(),
                title = category.title,
                menu = 'police_weapons_menu',
                options = categoryOptions
            })
        end
    end
    
    -- Adiciona botão de voltar
    table.insert(options, {
        title = 'Voltar',
        icon = 'arrow-left',
        menu = 'police_locker_menu'
    })
    
    lib.registerContext({
        id = 'police_weapons_menu',
        title = 'Armamento Policial',
        menu = 'police_locker_menu',
        options = options
    })
    
    lib.showContext('police_weapons_menu')
end

-- Função para abrir o menu de equipamentos especiais
function OpenSpecialEquipmentMenu()
    local options = {}
    
    -- Adiciona os equipamentos especiais ao menu
    for _, item in ipairs(Config.SpecialEquipment) do
        if HasAccess(item) then
            table.insert(options, {
                title = item.label,
                description = item.description,
                icon = item.icon,
                metadata = {
                    {label = 'Quantidade', value = item.count}
                },
                onSelect = function()
                    local loadingBar = lib.progressBar({
                        duration = 2000,
                        label = 'Coletando ' .. item.label .. '...',
                        useWhileDead = false,
                        canCancel = true,
                        disable = {
                            car = true,
                        },
                        anim = {
                            dict = 'anim@amb@clubhouse@tutorial@bkr_tut_ig3@',
                            clip = 'machinic_loop_mechandplayer'
                        },
                    })

                    if loadingBar then
                        TriggerServerEvent('police-locker:server:getItem', item.name, item.count)
                    end
                end
            })
        end
    end
    
    -- Adiciona botão de voltar
    table.insert(options, {
        title = 'Voltar',
        icon = 'arrow-left',
        menu = 'police_locker_menu'
    })
    
    lib.registerContext({
        id = 'police_special_menu',
        title = 'Equipamentos Especiais',
        menu = 'police_locker_menu',
        options = options
    })
    
    lib.showContext('police_special_menu')
end

-- Evento de notificação
RegisterNetEvent('police-locker:client:notify', function(message, type, icon)
    lib.notify({
        title = 'Armário Policial',
        description = message,
        type = type or 'info',
        icon = icon or 'shield-alt'
    })
end)