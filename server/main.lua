local QBCore = exports['qb-core']:GetCoreObject()
local itemCooldowns = {}

-- Função para verificar se o jogador tem um item no inventário
local function HasItem(src, item, count)
    local count = count or 1
    local Player = QBCore.Functions.GetPlayer(src)
    if not Player then return false end
    
    -- Usando a API do ox_inventory para verificar itens
    local hasItem = exports.ox_inventory:GetItemCount(src, item) >= count
    return hasItem
end

-- Função para adicionar item ao inventário do jogador
local function AddItem(src, item, count, metadata)
    local count = count or 1
    local metadata = metadata or {}
    local Player = QBCore.Functions.GetPlayer(src)
    if not Player then return false end
    
    -- Usando a API do ox_inventory para adicionar itens
    local success, response = exports.ox_inventory:AddItem(src, item, count, metadata)
    
    if not success then
        TriggerClientEvent('police-locker:client:notify', src, "Não foi possível pegar o item: " .. (response or "Inventário cheio"), "error", "ban")
        return false
    end
    
    return true
end

-- Função para verificar se o jogador está em cooldown para um item
local function IsOnCooldown(src, item)
    local identifier = GetPlayerIdentifier(src, 0) -- Obtém o identificador único do jogador
    
    if not Config.ItemCooldown or Config.ItemCooldown <= 0 then
        return false -- Sem cooldown configurado
    end
    
    -- Inicializa a tabela de cooldown do jogador se não existir
    if not itemCooldowns[identifier] then
        itemCooldowns[identifier] = {}
    end
    
    -- Verifica se o item está em cooldown
    if itemCooldowns[identifier][item] then
        local timeRemaining = (itemCooldowns[identifier][item] + Config.ItemCooldown) - GetGameTimer()
        
        if timeRemaining > 0 then
            -- Item ainda está em cooldown
            local minutesRemaining = math.ceil(timeRemaining / 60000)
            return true, minutesRemaining
        end
    end
    
    -- Item não está em cooldown
    return false
end

-- Função para definir cooldown para um item
local function SetCooldown(src, item)
    local identifier = GetPlayerIdentifier(src, 0)
    
    if not itemCooldowns[identifier] then
        itemCooldowns[identifier] = {}
    end
    
    itemCooldowns[identifier][item] = GetGameTimer()
end

-- Função para lidar com equipamento padrão
RegisterNetEvent('police-locker:server:getStandardEquipment', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    
    if not Player then return end
    
    -- Verifica se o jogador é policial
    local isPolice = false
    for jobName, _ in pairs(Config.PoliceJobs) do
        if Player.PlayerData.job.name == jobName then
            isPolice = true
            break
        end
    end
    
    if not isPolice then
        TriggerClientEvent('police-locker:client:notify', src, "Você não tem autorização para acessar este equipamento", "error", "ban")
        return
    end
    
    -- Fornece equipamento padrão
    local allItemsGiven = true
    for _, item in ipairs(Config.StandardEquipment) do
        local onCooldown, timeRemaining = IsOnCooldown(src, item.name)
        
        if onCooldown then
            TriggerClientEvent('police-locker:client:notify', src, "Você precisa esperar " .. timeRemaining .. " minutos para pegar " .. item.label .. " novamente", "error", "clock")
            allItemsGiven = false
        else
            if AddItem(src, item.name, item.count or 1) then
                SetCooldown(src, item.name)
            else
                allItemsGiven = false
            end
        end
    end
    
    if allItemsGiven then
        TriggerClientEvent('police-locker:client:notify', src, "Equipamento padrão retirado com sucesso", "success", "check")
    else
        TriggerClientEvent('police-locker:client:notify', src, "Alguns itens não puderam ser retirados", "warning", "exclamation-triangle")
    end
end)

-- Função para lidar com a obtenção de um item específico
RegisterNetEvent('police-locker:server:getItem', function(itemName, count)
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    
    if not Player then return end
    
    -- Encontra o item na configuração
    local itemConfig = nil
    for _, item in ipairs(Config.SpecialEquipment) do
        if item.name == itemName then
            itemConfig = item
            break
        end
    end
    
    if not itemConfig then
        TriggerClientEvent('police-locker:client:notify', src, "Item não encontrado no sistema", "error", "ban")
        return
    end
    
    -- Verifica acesso ao trabalho
    local hasJobAccess = false
    if itemConfig.jobs then
        for _, job in pairs(itemConfig.jobs) do
            if Player.PlayerData.job.name == job then
                hasJobAccess = true
                break
            end
        end
    else
        hasJobAccess = true -- Sem restrição de trabalho
    end
    
    if not hasJobAccess then
        TriggerClientEvent('police-locker:client:notify', src, "Você não tem autorização para acessar este equipamento", "error", "ban")
        return
    end
    
    -- Verifica acesso à patente
    if itemConfig.minGrade and Player.PlayerData.job.grade.level < itemConfig.minGrade then
        TriggerClientEvent('police-locker:client:notify', src, "Sua patente não permite acessar este equipamento", "error", "ban")
        return
    end
    
    -- Verifica cooldown
    local onCooldown, timeRemaining = IsOnCooldown(src, itemName)
    if onCooldown then
        TriggerClientEvent('police-locker:client:notify', src, "Você precisa esperar " .. timeRemaining .. " minutos para pegar " .. itemConfig.label .. " novamente", "error", "clock")
        return
    end
    
    -- Adiciona item ao inventário
    local itemCount = count or itemConfig.count or 1
    if AddItem(src, itemName, itemCount) then
        SetCooldown(src, itemName)
        TriggerClientEvent('police-locker:client:notify', src, "Você pegou " .. itemConfig.label, "success", "check")
    end
end)

-- Função para lidar com a obtenção de uma arma
RegisterNetEvent('police-locker:server:getWeapon', function(weaponName, ammoType, ammoAmount)
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    
    if not Player then return end
    
    -- Encontra a arma na configuração
    local weaponConfig = nil
    for _, weapon in ipairs(Config.Weapons) do
        if weapon.name == weaponName then
            weaponConfig = weapon
            break
        end
    end
    
    if not weaponConfig then
        TriggerClientEvent('police-locker:client:notify', src, "Arma não encontrada no sistema", "error", "ban")
        return
    end
    
    -- Verifica acesso ao trabalho
    local hasJobAccess = false
    if weaponConfig.jobs then
        for _, job in pairs(weaponConfig.jobs) do
            if Player.PlayerData.job.name == job then
                hasJobAccess = true
                break
            end
        end
    else
        hasJobAccess = true -- Sem restrição de trabalho
    end
    
    if not hasJobAccess then
        TriggerClientEvent('police-locker:client:notify', src, "Você não tem autorização para acessar esta arma", "error", "ban")
        return
    end
    
    -- Verifica acesso à patente
    if weaponConfig.minGrade and Player.PlayerData.job.grade.level < weaponConfig.minGrade then
        TriggerClientEvent('police-locker:client:notify', src, "Sua patente não permite acessar esta arma", "error", "ban")
        return
    end
    
    -- Verifica cooldown
    local onCooldown, timeRemaining = IsOnCooldown(src, weaponName)
    if onCooldown then
        TriggerClientEvent('police-locker:client:notify', src, "Você precisa esperar " .. timeRemaining .. " minutos para pegar " .. weaponConfig.label .. " novamente", "error", "clock")
        return
    end
    
    -- Adiciona arma ao inventário
    local weaponMetadata = {
        serial = string.upper(Player.PlayerData.charinfo.lastname) .. "-" .. math.random(10000, 99999),
        registered = true,
        ammo = 0
    }
    
    if AddItem(src, weaponName, 1, weaponMetadata) then
        SetCooldown(src, weaponName)
        TriggerClientEvent('police-locker:client:notify', src, "Você pegou " .. weaponConfig.label, "success", "check")
        
        -- Adiciona munição se a arma tem tipo de munição
        if ammoType and ammoAmount and ammoAmount > 0 then
            local ammoConfig = Config.AmmoTypes[ammoType]
            if ammoConfig then
                local ammoToGive = ammoConfig.count * ammoAmount
                if AddItem(src, ammoType, ammoToGive) then
                    TriggerClientEvent('police-locker:client:notify', src, "Você pegou " .. ammoAmount .. "x carregadores de munição", "success", "check")
                end
            end
        end
    end
end)

-- Evento para resetar cooldowns (apenas admin)
RegisterNetEvent('police-locker:server:resetCooldowns', function(target)
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    
    if not Player or not Player.PlayerData.job.name == "admin" then
        TriggerClientEvent('police-locker:client:notify', src, "Apenas administradores podem usar este comando", "error", "ban")
        return
    end
    
    if target then
        local identifier = GetPlayerIdentifier(target, 0)
        if identifier and itemCooldowns[identifier] then
            itemCooldowns[identifier] = {}
            TriggerClientEvent('police-locker:client:notify', src, "Cooldowns resetados para o jogador ID: " .. target, "success", "check")
            TriggerClientEvent('police-locker:client:notify', target, "Seus cooldowns de armário policial foram resetados por um administrador", "info", "clock")
        else
            TriggerClientEvent('police-locker:client:notify', src, "Jogador não encontrado ou não possui cooldowns", "error", "ban")
        end
    else
        itemCooldowns = {}
        TriggerClientEvent('police-locker:client:notify', src, "Todos os cooldowns de armário policial foram resetados", "success", "check")
    end
end)

-- Comando para admin resetar cooldowns
QBCore.Commands.Add('resetarcooldown', 'Resetar cooldowns de armário policial (Apenas Admin)', {{name = 'id', help = 'ID do Jogador (opcional)'}}, true, function(source, args)
    local src = source
    local targetId = tonumber(args[1])
    
    TriggerEvent('police-locker:server:resetCooldowns', targetId)
end, 'admin')