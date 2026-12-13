-- Please report any issues stemming from these overrides to Unaverage Joe.

if CLIENT then
    hook.Add("InitPostEntity", "EPS_Overrides", function()

        -- Low-poly Human [PLAYERMODEL] https://steamcommunity.com/sharedfiles/filedetails/?id=3226024708
        hook.Remove( "Think", "garbage_day_ChooseHandsModel" )

        -- Cinema (Fixed Edition) https://steamcommunity.com/sharedfiles/filedetails/?id=2419005587
        if GAMEMODE_NAME == "cinema_modded" then
            concommand.Remove("cinema_playermodel_selector")
            concommand.Add("cinema_playermodel_selector", Menu.Toggle)
        end

        -- Akittu's Stylized Milky https://steamcommunity.com/sharedfiles/filedetails/?id=3739418028
        -- Might look into Bodygroup to Handgroup mapping?
        hook.Remove( "PreDrawPlayerHands", "Akittu Milky hands" )

    end)
end

if SERVER then
    hook.Add("Initialize", "EPS_Overrides", function()
        return
    end)
end



