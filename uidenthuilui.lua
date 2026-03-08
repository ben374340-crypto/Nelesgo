local player = game.Players.LocalPlayer

-- UI
local gui = Instance.new("ScreenGui", player.PlayerGui)

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0,150,0,100)
frame.Position = UDim2.new(0,20,0,150)
frame.BackgroundColor3 = Color3.fromRGB(0,0,0)

-- Nút đổi võ
local fight = Instance.new("TextButton", frame)
fight.Size = UDim2.new(1,0,0.5,0)
fight.Position = UDim2.new(0,0,0,0)
fight.Text = "Đổi Võ"

fight.MouseButton1Click:Connect(function()
	game.Players.LocalPlayer.Character.Humanoid:EquipTool(
		game.Players.LocalPlayer.Backpack:FindFirstChildOfClass("Tool")
	)
end)

-- Nút đổi kiếm
local sword = Instance.new("TextButton", frame)
sword.Size = UDim2.new(1,0,0.5,0)
sword.Position = UDim2.new(0,0,0.5,0)
sword.Text = "Đổi Kiếm"

sword.MouseButton1Click:Connect(function()
	for i,v in pairs(player.Backpack:GetChildren()) do
		if v.ToolTip == "Sword" then
			player.Character.Humanoid:EquipTool(v)
		end
	end
end)
spawn(function()
	while task.wait(0.3) do
		for i,v in pairs(game.Workspace.Enemies:GetChildren()) do
			if v:FindFirstChild("Humanoid") 
			and v:FindFirstChild("HumanoidRootPart") 
			and v.Humanoid.Health > 0 then
				
				local player = game.Players.LocalPlayer
				local char = player.Character
				
				if char and char:FindFirstChild("HumanoidRootPart") then
					-- bám sau quái 3 studs
					char.HumanoidRootPart.CFrame =
						v.HumanoidRootPart.CFrame * CFrame.new(0,0,3)
				end
				
				break
			end
		end
	end
end)
local RS=game.ReplicatedStorage
local N=require(RS.Modules.Net)
local C=require(RS.Modules.CombatUtil)
local P=game.Players.LocalPlayer
local hit=N:RemoteEvent("RegisterHit",true)
local atk=RS.Modules.Net["RE/RegisterAttack"]
task.spawn(function()
while task.wait() do
local c=P.Character if not c then continue end
local r=c:FindFirstChild("HumanoidRootPart")
local t=c:FindFirstChildOfClass("Tool")
if not (r and t) then continue end
local id=tostring(P.UserId):sub(2,4)..tostring(coroutine.running()):sub(11,15)
local didy=false
for _,m in ipairs(workspace.Enemies:GetChildren()) do
local h,u=m:FindFirstChild("HumanoidRootPart"),m:FindFirstChild("Humanoid")
if h and u and u.Health>0 and (h.Position-r.Position).Magnitude<=60 then
if not didy then atk:FireServer() didy=true end
hit:FireServer(h,{{m,h}},nil,nil,id)
     end
end
for _,plr in ipairs(game.Players:GetPlayers()) do
if plr~=P and plr.Character then
local m=plr.Character
local h=m:FindFirstChild("HumanoidRootPart")
local u=m:FindFirstChild("Humanoid")
if h and u and u.Health>0 and (h.Position-r.Position).Magnitude<=60 then
if not didy then atk:FireServer() didy=true end
hit:FireServer(h,{{m,h}},nil,nil,id) 
                      end 
                 end
            end
       end
 end)