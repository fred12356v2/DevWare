
local Library = {}
Library.__index = Library

function Library:Init()
    if game.Players.LocalPlayer:FindFirstChild("PlayerGui") then
        self.PlayerGui = game.Players.LocalPlayer:WaitForChild("PlayerGui")
    end
    self.Windows = {}
end

function Library:Window(args)
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "LibraryUI"
    ScreenGui.Parent = self.PlayerGui

    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(0, 400, 0, 250)
    Frame.Position = UDim2.new(0.5, -200, 0.5, -125)
    Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    Frame.BorderSizePixel = 0
    Frame.Parent = ScreenGui

    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, 0, 0, 40)
    Title.BackgroundTransparency = 1
    Title.Text = args.title or "Window"
    Title.TextColor3 = Color3.fromRGB(255, 255, 255)
    Title.Font = Enum.Font.GothamBold
    Title.TextSize = 24
    Title.Parent = Frame

    local Footer = Instance.new("TextLabel")
    Footer.Size = UDim2.new(1, 0, 0, 20)
    Footer.Position = UDim2.new(0, 0, 1, -20)
    Footer.BackgroundTransparency = 1
    Footer.Text = args.footer or ""
    Footer.TextColor3 = Color3.fromRGB(200, 200, 200)
    Footer.Font = Enum.Font.Gotham
    Footer.TextSize = 14
    Footer.Parent = Frame

    local Icon = Instance.new("ImageLabel")
    Icon.Size = UDim2.new(0, 40, 0, 40)
    Icon.Position = UDim2.new(0, 5, 0, 0)
    Icon.BackgroundTransparency = 1
    Icon.Image = "rbxassetid://" .. (args.icon or 0)
    Icon.Parent = Frame

    table.insert(self.Windows, Frame)
end

return Library
