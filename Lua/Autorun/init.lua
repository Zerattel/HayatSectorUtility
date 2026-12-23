if CLIENT then return end
local characterID = "Zirnitra_creature_speciesjob"
local jobID = "drone"

local function MoveInvSlot(oldCharacter, newCharacter, invSlot)
    local item = oldCharacter.Inventory.GetItemInLimbSlot(invSlot)
    if (item ~= nil) then
        item.Drop() -- drop item to the ground
        local index = newCharacter.Inventory.FindLimbSlot(invSlot)
        newCharacter.Inventory.TryPutItem(item, index, true, false) -- move item to new character
    end
end

local function MoveAllItems(oldCharacter, newCharacter)
    for _, it in pairs(oldCharacter.Inventory.FindAllItems(nil, true, nil)) do
        for i=8,30,1 do
            if newCharacter.Inventory.CanBePutInSlot(it, i, false) then
                if newCharacter.Inventory.TryPutItem(it, i, false, false) then
                    break
                end
                
            end
        end
    end
    
end

local function RespawnCharacter(character)

	Entity.Spawner.AddCharacterToSpawnQueue(characterID, character.WorldPosition, function(newCharacter)
		local client = nil
		for key, value in pairs(Client.ClientList) do
			if value.Character == character then
				client = value
			end
		end

		MoveInvSlot(character, newCharacter, InvSlotType.Card)
        MoveInvSlot(character, newCharacter, InvSlotType.Headset)
        MoveInvSlot(character, newCharacter, InvSlotType.RightHand)
        MoveInvSlot(character, newCharacter, InvSlotType.LeftHand)
        MoveInvSlot(character, newCharacter, InvSlotType.Head)
        MoveInvSlot(character, newCharacter, InvSlotType.InnerClothes)
        MoveInvSlot(character, newCharacter, InvSlotType.OuterClothes)
        MoveInvSlot(character, newCharacter, InvSlotType.Bag)

		MoveAllItems(character, newCharacter)

        newCharacter.TeamID = character.TeamID
        newCharacter.SetOriginalTeam(character.TeamID)
        newCharacter.UpdateTeam()
        Game.GameSession.CrewManager.AddCharacter(newCharacter)
				
		local info = CharacterInfo(characterID)
		info.Job = Job(JobPrefab.Get(jobID))

		newCharacter.Info = info
		
		Entity.Spawner.AddEntityToRemoveQueue(character)

	end)
end

local function CheckAndAssignJob(character)
    if character.Name == characterID then
        if not character.HasJob(jobID) then
        local info = CharacterInfo(characterID)
		info.Job = Job(JobPrefab.Get(jobID))
        end
    end
end

Hook.Add("character.created", "convertJobs", function(character)
	Timer.Wait(function()
		if character.HasJob(jobID) and character.IsHuman then
			RespawnCharacter(character)
		elseif not character.IsHuman and character.Name == characterID then
			print("deleted duplicate character")

			if character.Inventory then
				for bb, items in pairs(character.Inventory.FindAllItems()) do
					Entity.Spawner.AddItemToRemoveQueue(items)
				end
			end
			Entity.Spawner.AddEntityToRemoveQueue(character)
		end
	end, 1000)
end)

Hook.Add("character.created", "character.spawned", CheckAndAssignJob)