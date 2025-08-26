local rootMenu  = 'police_root'
local equipMenu = 'police_equipment'
local globalId  = 'police_global'

local function hasPolicePermit()
    return Bridge.hasGroup({ 'slmpd' })
end

lib.registerRadial({
    id = equipMenu,
    items = {
        { label = 'Toggle\nShield', icon = 'shield-halved', onSelect = function() exports['RCND_Police']:toggleShield() end },
        { label = 'Deploy\nSpikes', icon = 'road-spikes', onSelect = function() exports['RCND_Police']:deploySpikestrip() end },
    }
})

lib.registerRadial({
    id = rootMenu,
    items = {
        { label = 'Equipment', icon = 'toolbox', menu = equipMenu }
    }
})

local function updateGlobalRadial()
    if hasPolicePermit() then
        if not lib.findRadialItem(globalId) then
            lib.addRadialItem({ {
                id = globalId,
                icon = 'shield-halved',
                label = 'Police',
                menu = rootMenu
            } })
        end
    else
        lib.removeRadialItem(globalId)
    end
end

CreateThread(function()
    while true do
        Wait(5000)
        updateGlobalRadial()
    end
end)

AddEventHandler('onResourceStart', function(resource)
    if resource ~= GetCurrentResourceName() then return end
    Wait(500)
    updateGlobalRadial()
end)
