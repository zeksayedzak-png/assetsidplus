-- ============================================
-- 📱 ASSET HUNTER PRO COMPLETE
-- All Categories + Phone Clipboard Copy
-- ============================================

local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer
local HttpService = game:GetService("HttpService")

print("🔍 ASSET HUNTER PRO COMPLETE LOADING...")

-- تقسيم إلى فئات منفصلة
local ASSET_CATEGORIES = {
    MESHES = {},
    TEXTURES = {},
    SOUNDS = {},
    ANIMATIONS = {},
    MODELS = {},
    TOOLS = {},
    ITEMS = {},
    SCRIPTS = {},
    PARTICLES = {},
    GUI = {}
}

-- جمع كل شيء مع الفصل
local function COLLECT_ALL_CATEGORIES()
    print("\n🎯 STARTING COMPLETE CATEGORY SCAN...")
    
    -- إعادة تهيئة
    for category, _ in pairs(ASSET_CATEGORIES) do
        ASSET_CATEGORIES[category] = {}
    end
    
    -- المسح الشامل
    for _, obj in pairs(game:GetDescendants()) do
        -- Meshes
        if obj:IsA("MeshPart") or obj:IsA("SpecialMesh") then
            if obj.MeshId ~= "" and string.find(obj.MeshId, "rbxassetid://") then
                local assetId = string.gsub(obj.MeshId, "rbxassetid://", "")
                table.insert(ASSET_CATEGORIES.MESHES, {
                    id = assetId,
                    name = obj.Name,
                    object = obj.ClassName,
                    path = obj:GetFullName()
                })
            end
        end
        
        -- Textures
        if obj:IsA("Decal") or obj:IsA("Texture") then
            if obj.Texture ~= "" and string.find(obj.Texture, "rbxassetid://") then
                local assetId = string.gsub(obj.Texture, "rbxassetid://", "")
                table.insert(ASSET_CATEGORIES.TEXTURES, {
                    id = assetId,
                    name = obj.Name,
                    object = obj.ClassName,
                    path = obj:GetFullName()
                })
            end
        end
        
        -- Sounds
        if obj:IsA("Sound") then
            if obj.SoundId ~= "" and string.find(obj.SoundId, "rbxassetid://") then
                local assetId = string.gsub(obj.SoundId, "rbxassetid://", "")
                table.insert(ASSET_CATEGORIES.SOUNDS, {
                    id = assetId,
                    name = obj.Name,
                    object = obj.ClassName,
                    path = obj:GetFullName()
                })
            end
        end
        
        -- Animations
        if obj:IsA("Animation") then
            if obj.AnimationId ~= "" and string.find(obj.AnimationId, "rbxassetid://") then
                local assetId = string.gsub(obj.AnimationId, "rbxassetid://", "")
                table.insert(ASSET_CATEGORIES.ANIMATIONS, {
                    id = assetId,
                    name = obj.Name,
                    object = obj.ClassName,
                    path = obj:GetFullName()
                })
            end
        end
        
        -- Models (كـ objects)
        if obj:IsA("Model") then
            local modelAssets = 0
            for _, child in pairs(obj:GetDescendants()) do
                if (child:IsA("MeshPart") and child.MeshId ~= "") or
                   (child:IsA("Decal") and child.Texture ~= "") then
                    modelAssets = modelAssets + 1
                end
            end
            
            if modelAssets > 0 then
                table.insert(ASSET_CATEGORIES.MODELS, {
                    name = obj.Name,
                    assetCount = modelAssets,
                    path = obj:GetFullName()
                })
            end
        end
        
        -- Tools
        if obj:IsA("Tool") then
            local toolAssets = 0
            for _, child in pairs(obj:GetDescendants()) do
                if (child:IsA("MeshPart") and child.MeshId ~= "") or
                   (child:IsA("Sound") and child.SoundId ~= "") then
                    toolAssets = toolAssets + 1
                end
            end
            
            if toolAssets > 0 then
                table.insert(ASSET_CATEGORIES.TOOLS, {
                    name = obj.Name,
                    assetCount = toolAssets,
                    path = obj:GetFullName()
                })
            end
        end
        
        -- Items (Part مع textures/meshes)
        if obj:IsA("Part") then
            local itemAssets = 0
            for _, child in pairs(obj:GetChildren()) do
                if (child:IsA("Decal") and child.Texture ~= "") or
                   (child:IsA("SpecialMesh") and child.MeshId ~= "") then
                    itemAssets = itemAssets + 1
                end
            end
            
            if itemAssets > 0 then
                table.insert(ASSET_CATEGORIES.ITEMS, {
                    name = obj.Name,
                    assetCount = itemAssets,
                    path = obj:GetFullName()
                })
            end
        end
        
        -- Scripts (لكن ليس Asset IDs)
        if obj:IsA("Script") or obj:IsA("LocalScript") or obj:IsA("ModuleScript") then
            table.insert(ASSET_CATEGORIES.SCRIPTS, {
                name = obj.Name,
                type = obj.ClassName,
                path = obj:GetFullName()
            })
        end
        
        -- Particles
        if obj:IsA("ParticleEmitter") then
            if obj.Texture ~= "" and string.find(obj.Texture, "rbxassetid://") then
                local assetId = string.gsub(obj.Texture, "rbxassetid://", "")
                table.insert(ASSET_CATEGORIES.PARTICLES, {
                    id = assetId,
                    name = obj.Name,
                    object = obj.ClassName,
                    path = obj:GetFullName()
                })
            end
        end
        
        -- GUI Images
        if obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
            if obj.Image ~= "" and string.find(obj.Image, "rbxassetid://") then
                local assetId = string.gsub(obj.Image, "rbxassetid://", "")
                table.insert(ASSET_CATEGORIES.GUI, {
                    id = assetId,
                    name = obj.Name,
                    object = obj.ClassName,
                    path = obj:GetFullName()
                })
            end
        end
    end
    
    -- طباعة النتائج
    local totalAssets = 0
    print("\n📊 SCAN RESULTS BY CATEGORY:")
    print("=" .. string.rep("=", 40))
    
    for category, items in pairs(ASSET_CATEGORIES) do
        if #items > 0 then
            local count = #items
            if category == "MODELS" or category == "TOOLS" or category == "ITEMS" then
                local assetSum = 0
                for _, item in pairs(items) do
                    assetSum = assetSum + (item.assetCount or 0)
                end
                print(category .. ": " .. #items .. " objects (" .. assetSum .. " total assets)")
                totalAssets = totalAssets + assetSum
            else
                print(category .. ": " .. #items)
                totalAssets = totalAssets + #items
            end
        end
    end
    
    print("=" .. string.rep("=", 40))
    print("🎯 TOTAL ASSET IDs: " .. totalAssets)
    
    return totalAssets
end

-- نسخ فئة محددة للهاتف
local function COPY_CATEGORY_TO_PHONE(category)
    print("\n📱 PREPARING " .. category .. " FOR PHONE COPY...")
    
    local items = ASSET_CATEGORIES[category]
    if not items or #items == 0 then
        return "❌ No items in category: " .. category
    end
    
    -- تجميع النص
    local text = "🎮 " .. category .. " FROM " .. game.Name .. "\n"
    text = text .. "📅 " .. os.date("%Y-%m-%d %H:%M:%S") .. "\n"
    text = text .. string.rep("=", 40) .. "\n\n"
    
    if category == "MESHES" or category == "TEXTURES" or 
       category == "SOUNDS" or category == "ANIMATIONS" or
       category == "PARTICLES" or category == "GUI" then
       
        for i, item in ipairs(items) do
            text = text .. "ID: " .. item.id .. "\n"
            text = text .. "Name: " .. item.name .. "\n"
            text = text .. "Type: " .. item.object .. "\n"
            text = text .. string.rep("-", 30) .. "\n"
        end
        
    elseif category == "MODELS" or category == "TOOLS" or category == "ITEMS" then
        
        for i, item in ipairs(items) do
            text = text .. "Name: " .. item.name .. "\n"
            text = text .. "Assets: " .. (item.assetCount or 0) .. "\n"
            text = text .. "Path: " .. item.path .. "\n"
            text = text .. string.rep("-", 30) .. "\n"
        end
        
    elseif category == "SCRIPTS" then
        
        for i, item in ipairs(items) do
            text = text .. "Name: " .. item.name .. "\n"
            text = text .. "Type: " .. item.type .. "\n"
            text = text .. "Path: " .. item.path .. "\n"
            text = text .. string.rep("-", 30) .. "\n"
        end
    end
    
    text = text .. "\n📊 Total: " .. #items .. " items"
    
    -- إنشاء نافذة للنسخ على الهاتف
    local screenGui = Instance.new("ScreenGui")
    local frame = Instance.new("Frame")
    local textBox = Instance.new("TextBox")
    local copyBtn = Instance.new("TextButton")
    local closeBtn = Instance.new("TextButton")
    
    screenGui.Name = "PhoneCopy_" .. category
    screenGui.Parent = localPlayer.PlayerGui
    
    frame.Size = UDim2.new(0.9, 0, 0.8, 0)
    frame.Position = UDim2.new(0.05, 0, 0.1, 0)
    frame.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
    frame.Parent = screenGui
    
    textBox.Size = UDim2.new(0.95, 0, 0.75, 0)
    textBox.Position = UDim2.new(0.025, 0, 0.05, 0)
    textBox.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
    textBox.TextColor3 = Color3.new(1, 1, 1)
    textBox.Text = text
    textBox.TextWrapped = true
    textBox.MultiLine = true
    textBox.ClearTextOnFocus = false
    textBox.Font = Enum.Font.Gotham
    textBox.TextSize = 12
    textBox.TextXAlignment = Enum.TextXAlignment.Left
    textBox.TextYAlignment = Enum.TextYAlignment.Top
    textBox.Parent = frame
    
    copyBtn.Text = "📋 SELECT & COPY"
    copyBtn.Size = UDim2.new(0.45, 0, 0.1, 0)
    copyBtn.Position = UDim2.new(0.025, 0, 0.85, 0)
    copyBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
    copyBtn.TextColor3 = Color3.new(1, 1, 1)
    copyBtn.Font = Enum.Font.GothamBold
    copyBtn.Parent = frame
    
    closeBtn.Text = "✓ CLOSE"
    closeBtn.Size = UDim2.new(0.45, 0, 0.1, 0)
    closeBtn.Position = UDim2.new(0.525, 0, 0.85, 0)
    closeBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
    closeBtn.TextColor3 = Color3.new(1, 1, 1)
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.Parent = frame
    
    -- أحداث
    copyBtn.MouseButton1Click:Connect(function()
        textBox:CaptureFocus()
        textBox.SelectionStart = 1
        textBox.CursorPosition = #textBox.Text
        copyBtn.Text = "✓ TEXT SELECTED"
    end)
    
    closeBtn.MouseButton1Click:Connect(function()
        screenGui:Destroy()
    end)
    
    -- حفظ في الذاكرة أيضًا
    _G["CopiedCategory_" .. category] = text
    
    return "✅ " .. category .. " ready for copy! Select text and copy manually."
end

-- نسخ الكل
local function COPY_ALL_TO_PHONE()
    print("\n📱 PREPARING ALL CATEGORIES FOR PHONE COPY...")
    
    local allText = "🎮 COMPLETE ASSET COLLECTION\n"
    allText = allText .. "Game: " .. game.Name .. "\n"
    allText = allText .. "Date: " .. os.date("%Y-%m-%d %H:%M:%S") .. "\n"
    allText = allText .. string.rep("=", 50) .. "\n\n"
    
    for category, items in pairs(ASSET_CATEGORIES) do
        if #items > 0 then
            allText = allText .. "\n📁 " .. category .. " (" .. #items .. ")\n"
            allText = allText .. string.rep("-", 40) .. "\n"
            
            if category == "MESHES" or category == "TEXTURES" or 
               category == "SOUNDS" or category == "ANIMATIONS" then
               
                for i, item in ipairs(items) do
                    if i <= 50 then -- حد لأداء الهاتف
                        allText = allText .. item.id .. " | " .. item.name .. "\n"
                    end
                end
                if #items > 50 then
                    allText = allText .. "... and " .. (#items - 50) .. " more\n"
                end
                
            elseif category == "MODELS" or category == "TOOLS" or category == "ITEMS" then
                
                for i, item in ipairs(items) do
                    if i <= 20 then
                        allText = allText .. item.name .. " (" .. (item.assetCount or 0) .. " assets)\n"
                    end
                end
                if #items > 20 then
                    allText = allText .. "... and " .. (#items - 20) .. " more\n"
                end
            end
        end
    end
    
    -- حفظ في StringValue للوصول السهل
    local stringValue = Instance.new("StringValue")
    stringValue.Name = "AllAssetsData"
    stringValue.Value = allText
    stringValue.Parent = localPlayer
    
    -- عرض للنسخ
    local screenGui = Instance.new("ScreenGui")
    local frame = Instance.new("Frame")
    local scrollFrame = Instance.new("ScrollingFrame")
    local textLabel = Instance.new("TextLabel")
    
    screenGui.Name = "AllAssetsCopy"
    screenGui.Parent = localPlayer.PlayerGui
    
    frame.Size = UDim2.new(0.95, 0, 0.9, 0)
    frame.Position = UDim2.new(0.025, 0, 0.05, 0)
    frame.BackgroundColor3 = Color3.fromRGB(20, 20, 40)
    frame.Parent = screenGui
    
    scrollFrame.Size = UDim2.new(0.96, 0, 0.85, 0)
    scrollFrame.Position = UDim2.new(0.02, 0, 0.05, 0)
    scrollFrame.BackgroundTransparency = 1
    scrollFrame.ScrollBarThickness = 8
    scrollFrame.Parent = frame
    
    textLabel.Size = UDim2.new(1, 0, 0, 0)
    textLabel.Position = UDim2.new(0, 0, 0, 0)
    textLabel.BackgroundTransparency = 1
    textLabel.TextColor3 = Color3.new(1, 1, 1)
    textLabel.Text = allText
    textLabel.Font = Enum.Font.Gotham
    textLabel.TextSize = 12
    textLabel.TextWrapped = true
    textLabel.TextXAlignment = Enum.TextXAlignment.Left
    textLabel.TextYAlignment = Enum.TextYAlignment.Top
    textLabel.AutomaticSize = Enum.AutomaticSize.Y
    textLabel.Parent = scrollFrame
    
    scrollFrame.CanvasSize = UDim2.new(0, 0, 0, textLabel.TextBounds.Y + 20)
    
    -- أزرار
    local copyBtn = Instance.new("TextButton")
    copyBtn.Text = "📋 SELECT ALL TEXT"
    copyBtn.Size = UDim2.new(0.6, 0, 0.08, 0)
    copyBtn.Position = UDim2.new(0.2, 0, 0.92, 0)
    copyBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
    copyBtn.TextColor3 = Color3.new(1, 1, 1)
    copyBtn.Font = Enum.Font.GothamBold
    copyBtn.Parent = frame
    
    local closeBtn = Instance.new("TextButton")
    closeBtn.Text = "✗ CLOSE"
    closeBtn.Size = UDim2.new(0.3, 0, 0.08, 0)
    closeBtn.Position = UDim2.new(0.65, 0, 0.92, 0)
    closeBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
    closeBtn.TextColor3 = Color3.new(1, 1, 1)
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.Parent = frame
    
    copyBtn.MouseButton1Click:Connect(function()
        -- محاكاة تحديد النص (على الهاتف يحتاج نسخ يدوي)
        local textBox = Instance.new("TextBox")
        textBox.Text = allText
        textBox.Visible = false
        textBox.Parent = frame
        
        textBox:CaptureFocus()
        textBox.SelectionStart = 1
        textBox.CursorPosition = #allText
        
        copyBtn.Text = "✓ READY TO COPY"
        textBox:Destroy()
    end)
    
    closeBtn.MouseButton1Click:Connect(function()
        screenGui:Destroy()
    end)
    
    return "✅ All categories ready! Select text and copy."
end

-- واجهة الهاتف الكاملة
local function CREATE_COMPLETE_PHONE_UI()
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "AssetHunterComplete"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = localPlayer:WaitForChild("PlayerGui")
    
    -- الإطار الرئيسي
    local mainFrame = Instance.new("Frame")
    mainFrame.Size = UDim2.new(0.95, 0, 0.9, 0)
    mainFrame.Position = UDim2.new(0.025, 0, 0.05, 0)
    mainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 35)
    mainFrame.BackgroundTransparency = 0.1
    mainFrame.Parent = screenGui
    
    -- العنوان
    local title = Instance.new("TextLabel")
    title.Text = "📱 ASSET HUNTER - COMPLETE"
    title.Size = UDim2.new(1, 0, 0.07, 0)
    title.BackgroundColor3 = Color3.fromRGB(60, 60, 120)
    title.TextColor3 = Color3.new(1, 1, 1)
    title.Font = Enum.Font.GothamBlack
    title.TextScaled = true
    title.Parent = mainFrame
    
    -- شريط التحكم
    local controlFrame = Instance.new("Frame")
    controlFrame.Size = UDim2.new(1, 0, 0.1, 0)
    controlFrame.Position = UDim2.new(0, 0, 0.08, 0)
    controlFrame.BackgroundTransparency = 1
    controlFrame.Parent = mainFrame
    
    local scanBtn = Instance.new("TextButton")
    scanBtn.Text = "🔍 SCAN ALL"
    scanBtn.Size = UDim2.new(0.48, 0, 0.9, 0)
    scanBtn.Position = UDim2.new(0.01, 0, 0.05, 0)
    scanBtn.BackgroundColor3 = Color3.fromRGB(0, 100, 200)
    scanBtn.TextColor3 = Color3.new(1, 1, 1)
    scanBtn.Font = Enum.Font.GothamBold
    scanBtn.TextScaled = true
    scanBtn.Parent = controlFrame
    
    local copyAllBtn = Instance.new("TextButton")
    copyAllBtn.Text = "📋 COPY ALL"
    copyAllBtn.Size = UDim2.new(0.48, 0, 0.9, 0)
    copyAllBtn.Position = UDim2.new(0.51, 0, 0.05, 0)
    copyAllBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 100)
    copyAllBtn.TextColor3 = Color3.new(1, 1, 1)
    copyAllBtn.Font = Enum.Font.GothamBold
    copyAllBtn.TextScaled = true
    copyAllBtn.Parent = controlFrame
    
    -- فئات الأصول
    local categoriesFrame = Instance.new("ScrollingFrame")
    categoriesFrame.Size = UDim2.new(0.98, 0, 0.7, 0)
    categoriesFrame.Position = UDim2.new(0.01, 0, 0.2, 0)
    categoriesFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
    categoriesFrame.BackgroundTransparency = 0.1
    categoriesFrame.ScrollBarThickness = 6
    categoriesFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
    categoriesFrame.Parent = mainFrame
    
    -- قائمة الفئات
    local categoryList = {
        {"🟦 MESHES", "MESHES", Color3.fromRGB(0, 100, 200)},
        {"🟩 TEXTURES", "TEXTURES", Color3.fromRGB(0, 150, 100)},
        {"🟧 SOUNDS", "SOUNDS", Color3.fromRGB(200, 100, 0)},
        {"🟪 ANIMATIONS", "ANIMATIONS", Color3.fromRGB(150, 0, 150)},
        {"🔷 MODELS", "MODELS", Color3.fromRGB(0, 150, 200)},
        {"🔧 TOOLS", "TOOLS", Color3.fromRGB(200, 150, 0)},
        {"📦 ITEMS", "ITEMS", Color3.fromRGB(150, 100, 50)},
        {"📝 SCRIPTS", "SCRIPTS", Color3.fromRGB(100, 100, 100)},
        {"✨ PARTICLES", "PARTICLES", Color3.fromRGB(200, 100, 200)},
        {"🖼️ GUI", "GUI", Color3.fromRGB(100, 150, 200)}
    }
    
    local categoryButtons = {}
    
    for i, categoryInfo in ipairs(categoryList) do
        local categoryFrame = Instance.new("Frame")
        categoryFrame.Size = UDim2.new(0.96, 0, 0, 80)
        categoryFrame.Position = UDim2.new(0.02, 0, 0, (i-1) * 85)
        categoryFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
        categoryFrame.BackgroundTransparency = 0.2
        categoryFrame.Parent = categoriesFrame
        
        -- اسم الفئة
        local nameLabel = Instance.new("TextLabel")
        nameLabel.Text = categoryInfo[1]
        nameLabel.Size = UDim2.new(0.6, 0, 0.4, 0)
        nameLabel.Position = UDim2.new(0.05, 0, 0.1, 0)
        nameLabel.BackgroundTransparency = 1
        nameLabel.TextColor3 = Color3.new(1, 1, 1)
        nameLabel.Font = Enum.Font.GothamBold
        nameLabel.TextSize = 16
        nameLabel.TextXAlignment = Enum.TextXAlignment.Left
        nameLabel.Parent = categoryFrame
        
        -- العدد
        local countLabel = Instance.new("TextLabel")
        countLabel.Name = "CountLabel"
        countLabel.Text = "0"
        countLabel.Size = UDim2.new(0.3, 0, 0.4, 0)
        countLabel.Position = UDim2.new(0.65, 0, 0.1, 0)
        countLabel.BackgroundTransparency = 1
        countLabel.TextColor3 = Color3.fromRGB(200, 200, 100)
        countLabel.Font = Enum.Font.GothamBold
        countLabel.TextSize = 18
        countLabel.TextXAlignment = Enum.TextXAlignment.Right
        countLabel.Parent = categoryFrame
        
        -- زر النسخ
        local copyBtn = Instance.new("TextButton")
        copyBtn.Text = "📋 COPY"
        copyBtn.Size = UDim2.new(0.9, 0, 0.4, 0)
        copyBtn.Position = UDim2.new(0.05, 0, 0.55, 0)
        copyBtn.BackgroundColor3 = categoryInfo[3]
        copyBtn.TextColor3 = Color3.new(1, 1, 1)
        copyBtn.Font = Enum.Font.GothamBold
        copyBtn.TextSize = 14
        copyBtn.Parent = categoryFrame
        
        -- حفظ المرجع
        categoryButtons[categoryInfo[2]] = {
            frame = categoryFrame,
            countLabel = countLabel,
            copyBtn = copyBtn
        }
        
        -- حدث النسخ
        copyBtn.MouseButton1Click:Connect(function()
            COPY_CATEGORY_TO_PHONE(categoryInfo[2])
        end)
    end
    
    categoriesFrame.CanvasSize = UDim2.new(0, 0, 0, #categoryList * 85)
    
    -- Status
    local statusLabel = Instance.new("TextLabel")
    statusLabel.Text = "Ready to scan... Game: " .. game.Name
    statusLabel.Size = UDim2.new(0.98, 0, 0.06, 0)
    statusLabel.Position = UDim2.new(0.01, 0, 0.92, 0)
    statusLabel.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
    statusLabel.TextColor3 = Color3.new(1, 1, 1)
    statusLabel.Font = Enum.Font.Gotham
    statusLabel.TextWrapped = true
    statusLabel.Parent = mainFrame
    
    -- تحديث الأعداد
    local function updateCategoryCounts()
        for category, btnData in pairs(categoryButtons) do
            local count = #ASSET_CATEGORIES[category]
            if count > 0 then
                btnData.countLabel.Text = tostring(count)
                btnData.copyBtn.Text = "📋 COPY (" .. count .. ")"
            else
                btnData.countLabel.Text = "0"
                btnData.copyBtn.Text = "📋 COPY"
            end
        end
    end
    
    -- أحداث الأزرار الرئيسية
    scanBtn.MouseButton1Click:Connect(function()
        scanBtn.Text = "SCANNING..."
        scanBtn.BackgroundColor3 = Color3.fromRGB(255, 150, 0)
        statusLabel.Text = "Scanning all categories..."
        
        task.spawn(function()
            local total = COLLECT_ALL_CATEGORIES()
            updateCategoryCounts()
            
            scanBtn.Text = "🔍 RESCAN"
            scanBtn.BackgroundColor3 = Color3.fromRGB(0, 100, 200)
            statusLabel.Text = "✅ Found " .. total .. " total asset IDs across all categories!"
        end)
    end)
    
    copyAllBtn.MouseButton1Click:Connect(function()
        copyAllBtn.Text = "PREPARING..."
        copyAllBtn.BackgroundColor3 = Color3.fromRGB(255, 150, 0)
        
        task.spawn(function()
            local result = COPY_ALL_TO_PHONE()
            
            copyAllBtn.Text = "📋 COPIED!"
            statusLabel.Text = result
            
            wait(3)
            copyAllBtn.Text = "📋 COPY ALL"
            copyAllBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 100)
        end)
    end)
    
    return screenGui
end

-- ============================================
-- 🚀 START EXECUTION
-- ============================================

-- إنشاء الواجهة
CREATE_COMPLETE_PHONE_UI()

-- بدء المسح التلقائي
wait(3)
print("\n" .. string.rep("=", 60))
print("📱 ASSET HUNTER PRO - COMPLETE EDITION")
print("🎯 All Categories + Phone Clipboard")
print("📱 Designed for mobile copy/paste")
print(string.rep("=", 60))

print("\n✅ Complete interface loaded!")
print("📁 Categories included:")
print("   • MESHES • TEXTURES • SOUNDS")
print("   • ANIMATIONS • MODELS • TOOLS")
print("   • ITEMS • SCRIPTS • PARTICLES • GUI")

print("\n📱 Features:")
print("   • Individual category copy")
print("   • Copy all categories")
print("   • Phone-friendly copy interface")
print("   • Real-time category counts")

print("\n⚡ Auto-scanning in 2 seconds...")
wait(2)

-- مسح تلقائي
local total = COLLECT_ALL_CATEGORIES()
print("✅ Auto-scan complete! Found " .. total .. " total assets")
