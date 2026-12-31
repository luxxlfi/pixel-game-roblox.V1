--!strict
-- Tombol ajakan di atas benda yang bisa dipakai (ProximityPrompt dengan Style Custom), misalnya "[E] Belanja".
local ProximityPromptService = game:GetService("ProximityPromptService")
local RunService = game:GetService("RunService")

local Hud = require(script.Parent.Hud)

local HEIGHT = 3.4 -- tinggi tombol dari tengah benda, dalam stud
local KEYS = {
	[Enum.ProximityPromptInputType.Keyboard] = "[E] ",
	[Enum.ProximityPromptInputType.Gamepad] = "[X] ",
}

local Prompts = {}
local current: ProximityPrompt? = nil

-- Ada benda yang siap dipakai, jadi tombol E untuk benda itu dan bukan untuk alat.
function Prompts.active(): boolean
	return current ~= nil
end

function Prompts.start()
	local bubble = Hud.button("Ajakan", Hud.gui)
	bubble.AnchorPoint = Vector2.new(0.5, 1)
	bubble.Visible = false
	Hud.fit(bubble)
	bubble.InputBegan:Connect(function(input)
		local kind = input.UserInputType
		if current and (kind == Enum.UserInputType.MouseButton1 or kind == Enum.UserInputType.Touch) then
			current:InputHoldBegin()
			current:InputHoldEnd()
		end
	end)

	ProximityPromptService.PromptShown:Connect(function(prompt, inputType)
		if prompt.Style == Enum.ProximityPromptStyle.Custom then
			current = prompt
			bubble.Text = (KEYS[inputType] or "") .. prompt.ActionText
			bubble.Size = UDim2.fromOffset(#bubble.Text * 10 + 28, 40)
		end
	end)
	ProximityPromptService.PromptHidden:Connect(function(prompt)
		if current == prompt then
			current = nil
		end
	end)
	RunService.RenderStepped:Connect(function()
		local part = current and current.Parent
		local visible = false
		if part and part:IsA("BasePart") and not Hud.menu() then
			local point, onScreen = workspace.CurrentCamera:WorldToScreenPoint(part.Position + Vector3.new(0, HEIGHT, 0))
			bubble.Position = UDim2.fromOffset(point.X, point.Y)
			visible = onScreen
		end
		bubble.Visible = visible
	end)
end

return Prompts
