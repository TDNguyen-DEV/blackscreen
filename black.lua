-- Khởi tạo các dịch vụ cần thiết
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- Bắt đầu tạo Giao diện Đen
local function createBlackOverlay()
    -- 1. Tạo một ScreenGui (Container cho tất cả các phần tử UI khác)
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "BlackOverlayGui"
    screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    
    -- 2. Tạo một Frame (Màn hình/Tấm che thực tế)
    local blackFrame = Instance.new("Frame")
    blackFrame.Name = "BlackScreen"
    
    -- Đặt kích thước để che toàn bộ màn hình
    blackFrame.Size = UDim2.new(1, 0, 1, 0) -- X Scale = 1, Y Scale = 1 (100% của ScreenGui)
    
    -- Đặt màu đen
    blackFrame.BackgroundColor3 = Color3.new(0, 0, 0) -- RGB (0, 0, 0) = Đen
    
    -- Đặt độ trong suốt (0 là hoàn toàn mờ đục - Mặc định)
    blackFrame.BackgroundTransparency = 0
    
    -- Đặt độ sâu vẽ cao nhất để đảm bảo nó ở trên mọi thứ
    blackFrame.ZIndex = 10 
    
    -- Đặt Parent của Frame là ScreenGui để nó hiển thị
    blackFrame.Parent = screenGui
end

-- Gọi hàm để tạo màn đen
createBlackOverlay()

-- Bạn có thể thêm các chức năng để làm mờ dần/hiện dần sau này nếu cần.
