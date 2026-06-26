local Workspace = game:GetService("Workspace")

-- Функция для легкой оптимизации
local function safeOptimize(parent)
    for _, obj in pairs(parent:GetChildren()) do
        -- Пропускаем персонажей (не трогаем модели с гуманоидами)
        if obj:IsA("Model") and obj:FindFirstChild("Humanoid") then
            continue
        end

        if obj:IsA("BasePart") then
            -- Меняем материал на Plastic для снижения нагрузки, 
            -- не удаляя сам объект
            obj.Material = Enum.Material.Plastic
            obj.Reflectance = 0
            obj.CastShadow = false -- Убираем тени от объектов для FPS
        elseif obj:IsA("Decal") or obj:IsA("Texture") then
            -- Удаляем только наклейки/текстуры, но не саму геометрию
            obj:Destroy()
        end
        
        -- Рекурсия для вложенных объектов
        if #obj:GetChildren() > 0 then
            safeOptimize(obj)
        end
    end
end

-- Запуск оптимизации
safeOptimize(Workspace)

-- Слушаем добавление новых объектов
Workspace.DescendantAdded:Connect(function(child)
    if child:IsA("BasePart") and not child:FindFirstAncestorOfClass("Model") then
        child.Material = Enum.Material.Plastic
        child.CastShadow = false
    end
end)
