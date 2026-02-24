-----------------------------------------------------------------------------------------------------------------------------------------
-- VRP
-----------------------------------------------------------------------------------------------------------------------------------------
local Tunnel = module("vrp","lib/Tunnel")
local Proxy = module("vrp","lib/Proxy")
vRPC = Tunnel.getInterface("vRP")
vRP = Proxy.getInterface("vRP")
-----------------------------------------------------------------------------------------------------------------------------------------
-- CONNECTION
-----------------------------------------------------------------------------------------------------------------------------------------
Creative = {}
Tunnel.bindInterface("initial",Creative)
-----------------------------------------------------------------------------------------------------------------------------------------
-- SAVE
-----------------------------------------------------------------------------------------------------------------------------------------
function Creative.Save(vehName)
	local source = source
	local Passport = vRP.Passport(source)
	if Passport then
        local Identity = vRP.Identity(Passport)
        local vehicle = vRP.Query("vehicles/selectVehicles",{ Passport = Passport, vehicle = vehName })
        if vehicle[1] then
            TriggerClientEvent("Notify",source,"amarelo","Já possui um <b>"..vehName.."</b>.",3000)
            return
        else
            exports.oxmysql:query_async("INSERT IGNORE INTO vehicles(Passport,vehicle,plate,work,rental,tax) VALUES(@Passport,@vehicle,@plate,@work,@rental,UNIX_TIMESTAMP() + 604800)",{ Passport = Passport, vehicle = vehName, plate = vRP.GeneratePlate(), rental = os.time() + 604800, work = "false" })
            if NotifyConfig then
                TriggerClientEvent("Notify", source, "azul","Seja bem-vindo(a) à 011RP São Paulo! Nossa equipe trabalha diariamente para oferecer a melhor experiência de roleplay. Entre em nosso Discord para dúvidas e sugestões: discord.gg/011rp. <br><br>Tenha uma ótima estadia e um excelente jogo. Bem-vindo(a) " .. Identity["name"] .. " " ..Identity["name2"], 10000)
                TriggerClientEvent("Notify",source,"verde","Veiculo "..vehName.." adicionado em sua garagem, Lembrando que a duração do mesmo é de 7 dias!!!",10000)
            end
        end
	end
end
