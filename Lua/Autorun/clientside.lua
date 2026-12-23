if SERVER then return end

Hook.Add("character.created", "add to crew", function(character)
    Timer.Wait(function()
        if character.info ~= null then
        end
        if character.info ~= null and character.info.TeamID == CharacterTeamType.Team1 then
            local allowedSpecies = {"Zirnitra_creature_speciesjob"}

            if character then
                for _, species in ipairs(allowedSpecies) do
                    if character.SpeciesName == species then
                        Game.GameSession.CrewManager.AddCharacter(character)
                        break
                    end
                end
            end

        end
    end, 1000)
end)