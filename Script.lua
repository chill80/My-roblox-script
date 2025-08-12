game.Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function(character)
        local rightHand = character:WaitForChild("RightHand", 5) or character:WaitForChild("Right Arm", 5)
        if not rightHand then return end

        -- Create the glowing effect part
        local glow = Instance.new("Part")
        glow.Name = "GlowAura"
        glow.Size = Vector3.new(1,1,1)
        glow.Material = Enum.Material.Neon
        glow.BrickColor = BrickColor.new("Bright blue")
        glow.Anchored = false
        glow.CanCollide = false
        glow.Transparency = 0.5
        glow.Parent = character

        -- Weld glow to right hand
        local weld = Instance.new("WeldConstraint")
        weld.Part0 = rightHand
        weld.Part1 = glow
        weld.Parent = glow

        -- Optional: Make it pulse color or size (simple loop)
        spawn(function()
            local increasing = true
            while glow and glow.Parent do
                for i = 0.5, 1, 0.05 do
                    glow.Transparency = i
                    wait(0.05)
                end
                for i = 1, 0.5, -0.05 do
                    glow.Transparency = i
                    wait(0.05)
                end
            end
        end)
    end)
end)
