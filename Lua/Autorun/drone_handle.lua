local droneHandles = {}

-- 1. Собираем поручни при запуске
for item in Item.ItemList do
    if item.HasTag("drone_handle") then
        table.insert(droneHandles, item)
    end
end

-- 2. Отслеживаем новые поручни
Hook.Add("item.created", "TrackDroneHandles", function(item)
    if item.HasTag("drone_handle") then
        table.insert(droneHandles, item)
    end
end)

-- 3. Основной цикл физики
Hook.Add("think", "DroneHandleAttachment", function()
    for _, item in pairs(droneHandles) do
        if item and not item.Removed then
            local controller = item.GetComponentString("Controller")
            
            if controller and controller.User then
                local character = controller.User
                
                -- Если игрок нажал пробел (рэгдолл) или потерял сознание - отпускаем
                if not character.IsRagdolled and not character.IsDead then
                    
                    -- Получаем нужные части тела
                    local collider = character.AnimController.Collider
                    local torso = character.AnimController.MainLimb
                    local rightHand = character.AnimController.GetLimb(LimbType.RightHand)
                    local leftHand = character.AnimController.GetLimb(LimbType.LeftHand)
                    
                    local targetWorldPos = item.WorldPosition
                    
                    -- === ГЛАВНЫЙ СЕКРЕТ: СКОРОСТЬ ДРОНА ===
                    -- Если поручень находится на дроне (а дрон считается субмариной)
                    local subVelocity = Vector2(0, 0)
                    if item.Submarine then
                        subVelocity = item.Submarine.Velocity
                    end
                    
                    -- Вычисляем дистанцию от торса до поручня (в метрах)
                    local diffX = (targetWorldPos.X - torso.WorldPosition.X) / 100
                    local diffY = (targetWorldPos.Y - torso.WorldPosition.Y) / 100
                    
                    -- Формируем финальную скорость: Скорость дрона + упругая подтяжка (коэффициент 10)
                    local finalTorsoVelocity = Vector2(
                        subVelocity.X + (diffX * 10), 
                        subVelocity.Y + (diffY * 10)
                    )
                    
                    -- Применяем скорость и к главному коллайдеру, и к торсу.
                    -- Теперь вода не будет тормозить персонажа, он "летит" вместе с дроном!
                    collider.LinearVelocity = finalTorsoVelocity
                    torso.body.LinearVelocity = finalTorsoVelocity
                    
                    -- === ФИКСАЦИЯ РУК ===
                    -- Руки подтягиваем более жестко (коэффициент 25), чтобы визуально кисти не отрывались
                    if rightHand then
                        local rhX = (targetWorldPos.X - rightHand.WorldPosition.X) / 100
                        local rhY = (targetWorldPos.Y - rightHand.WorldPosition.Y) / 100
                        rightHand.body.LinearVelocity = Vector2(
                            subVelocity.X + (rhX * 25), 
                            subVelocity.Y + (rhY * 25)
                        )
                    end
                    
                    if leftHand then
                        local lhX = (targetWorldPos.X - leftHand.WorldPosition.X) / 100
                        local lhY = (targetWorldPos.Y - leftHand.WorldPosition.Y) / 100
                        leftHand.body.LinearVelocity = Vector2(
                            subVelocity.X + (lhX * 25), 
                            subVelocity.Y + (lhY * 25)
                        )
                    end
                end
            end
        end
    end
end)