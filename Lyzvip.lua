local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

-- SERVICES
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local TeleportService = game:GetService("TeleportService")
local UserInputService = game:GetService("UserInputService")
local Mouse = LocalPlayer:GetMouse()

-- VARIABEL
local espEnabled = false
local noclip = false

-- WINDOW SETUP
local Window = Rayfield:CreateWindow({
   Name = "LyZ Script [ULTIMATE VIP]",
   LoadingTitle = "Loading Ultimate Features...",
   LoadingSubtitle = "By Bro Jago",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "LyZConfig", 
      FileName = "LyZManager"
   },
   KeySystem = false, 
})

-- ==========================================================
-- TAB 1: MAIN (AUTO FARM & GERAKAN)
-- ==========================================================
local MainTab = Window:CreateTab("Main Features", 4483362458)

MainTab:CreateSection("Movement Dewa")

MainTab:CreateSlider({
   Name = "WalkSpeed (Lari Cepat)",
   Range = {16, 350},
   Increment = 1,
   Suffix = "Speed",
   CurrentValue = 16,
   Flag = "SpeedSlider", 
   Callback = function(Value)
      if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
         LocalPlayer.Character.Humanoid.WalkSpeed = Value
      end
   end,
})

MainTab:CreateSlider({
   Name = "JumpPower (Lompat Tinggi)",
   Range = {50, 500},
   Increment = 5,
   Suffix = "Power",
   CurrentValue = 50,
   Flag = "JumpSlider", 
   Callback = function(Value)
      if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
         LocalPlayer.Character.Humanoid.UseJumpPower = true
         LocalPlayer.Character.Humanoid.JumpPower = Value
      end
   end,
})

MainTab:CreateToggle({
   Name = "Infinite Jump (Terbang)",
   CurrentValue = false,
   Flag = "InfJump", 
   Callback = function(Value)
      _G.InfJump = Value
   end,
})

-- LOGIC INF JUMP
UserInputService.JumpRequest:Connect(function()
    if _G.InfJump then
        LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):ChangeState("Jumping")
    end
end)

MainTab:CreateToggle({
   Name = "Noclip (Tembus Tembok)",
   CurrentValue = false,
   Flag = "Noclip", 
   Callback = function(Value)
      noclip = Value
   end,
})

-- LOGIC NOCLIP
RunService.Stepped:Connect(function()
    if noclip and LocalPlayer.Character then
        for _, v in pairs(LocalPlayer.Character:GetDescendants()) do
            if v:IsA("BasePart") and v.CanCollide == true then
                v.CanCollide = false
            end
        end
    end
end)


-- ==========================================================
-- TAB 2: TELEPORT (PINDAH TEMPAT)
-- ==========================================================
local TeleportTab = Window:CreateTab("Teleport", 4483345998)

TeleportTab:CreateSection("Teleport Pintar")

TeleportTab:CreateToggle({
   Name = "Ctrl + Click Teleport",
   CurrentValue = false,
   Flag = "ClickTP", 
   Callback = function(Value)
      _G.ClickTP = Value
   end,
})

-- LOGIC CLICK TP
Mouse.Button1Down:Connect(function()
    if _G.ClickTP and UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
        if Mouse.Target then
            LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(Mouse.Hit.p + Vector3.new(0, 3, 0))
        end
    end
end)

TeleportTab:CreateButton({
   Name = "Teleport ke Atas (50 Studs)",
   Callback = function()
      LocalPlayer.Character.HumanoidRootPart.CFrame = LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, 50, 0)
   end
})

TeleportTab:CreateButton({
   Name = "Teleport Maju (Tembus Pintu)",
   Callback = function()
      LocalPlayer.Character.HumanoidRootPart.CFrame = LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, -10)
   end
})

TeleportTab:CreateParagraph({Title = "Koordinat Saat Ini", Content = "Gunakan ini untuk mencatat posisi puncak gunung!"})

TeleportTab:CreateButton({
   Name = "Print Koordinat (Cek Console F9)",
   Callback = function()
       print("POSISI KAMU: ", LocalPlayer.Character.HumanoidRootPart.Position)
       Rayfield:Notify({Title = "Tercatat", Content = "Cek Console (F9) untuk melihat koordinat X,Y,Z"})
   end
})

-- ==========================================================
-- TAB 3: VISUAL (ESP & WALLHACK)
-- ==========================================================
local VisualTab = Window:CreateTab("Visuals", 4483362458)

VisualTab:CreateSection("ESP Player")

VisualTab:CreateToggle({
   Name = "ESP Name (Lihat Nama Tembus)",
   CurrentValue = false,
   Flag = "ESPName", 
   Callback = function(Value)
        espEnabled = Value
        if espEnabled then
            -- Simple ESP Loop
            for _, v in pairs(Players:GetPlayers()) do
                if v ~= LocalPlayer and v.Character and v.Character:FindFirstChild("Head") then
                    if not v.Character.Head:FindFirstChild("ESP_Tag") then
                        local bill = Instance.new("BillboardGui", v.Character.Head)
                        bill.Name = "ESP_Tag"
                        bill.Size = UDim2.new(0, 100, 0, 50)
                        bill.Adornee = v.Character.Head
                        bill.AlwaysOnTop = true
                        
                        local nameLabel = Instance.new("TextLabel", bill)
                        nameLabel.Text = v.Name
                        nameLabel.Size = UDim2.new(1, 0, 1, 0)
                        nameLabel.BackgroundTransparency = 1
                        nameLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
                        nameLabel.TextStrokeTransparency = 0
                    end
                end
            end
        else
            -- Hapus ESP
            for _, v in pairs(Players:GetPlayers()) do
                if v.Character and v.Character:FindFirstChild("Head") and v.Character.Head:FindFirstChild("ESP_Tag") then
                    v.Character.Head.ESP_Tag:Destroy()
                end
            end
        end
   end,
})

-- ==========================================================
-- TAB 4: MISC & SERVER
-- ==========================================================
local MiscTab = Window:CreateTab("Misc", 4483345998)

MiscTab:CreateSection("Server Tools")

MiscTab:CreateButton({
   Name = "Server Hop (Ganti Server)",
   Callback = function()
      local PlaceID = game.PlaceId
      local AllIDs = {}
      local Found = false
      local String = game:HttpGet("https://games.roblox.com/v1/games/" .. PlaceID .. "/servers/Public?sortOrder=Asc&limit=100")
      local Data = game:GetService("HttpService"):JSONDecode(String)
      for i, v in pairs(Data.data) do
         if v.playing < v.maxPlayers then
            table.insert(AllIDs, v.id)
         end
      end
      if #AllIDs > 0 then
         TeleportService:TeleportToPlaceInstance(PlaceID, AllIDs[math.random(1, #AllIDs)], LocalPlayer)
      else
         Rayfield:Notify({Title = "Gagal", Content = "Tidak ada server lain ditemukan!"})
      end
   end
})

MiscTab:CreateButton({
   Name = "Rejoin Server (Masuk Ulang)",
   Callback = function()
      TeleportService:Teleport(game.PlaceId, LocalPlayer)
   end
})

MiscTab:CreateSection("Performance")

MiscTab:CreateButton({
   Name = "FPS Booster (Hapus Lag)",
   Callback = function()
       for _, v in pairs(Workspace:GetDescendants()) do
           if v:IsA("BasePart") and not v.Parent:FindFirstChild("Humanoid") then
               v.Material = Enum.Material.SmoothPlastic
               if v:IsA("Texture") then v:Destroy() end
           end
       end
       Rayfield:Notify({Title = "FPS Boosted", Content = "Grafik diturunkan agar lancar!"})
   end
})

-- ==========================================================
-- INFO TAB
-- ==========================================================
local InfoTab = Window:CreateTab("Info", 4483345998)
InfoTab:CreateLabel("LyZ Script Ultimate Version")
InfoTab:CreateLabel("Created by Bro Jago")
InfoTab:CreateLabel("Enjoy Manjat Gunungnya Bro!")

Rayfield:Notify({
   Title = "ULTIMATE LOADED",
   Content = "Semua fitur VIP sudah aktif. Cek tab Teleport & Visuals!",
   Duration = 6.5,
   Image = 4483345998,
})