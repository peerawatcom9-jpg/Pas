-- โหลด Rayfield UI Library
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

-- สร้างหน้าต่างหลัก (Window)
local Window = Rayfield:CreateWindow({
   Name = "My Custom Hub",
   LoadingTitle = "กำลังโหลดสคริปต์...",
   LoadingSubtitle = "by Your Name",
   ConfigurationSaving = {
      Enabled = false,
   },
   Discord = {
      Enabled = false,
   },
   KeySystem = false -- ตั้งเป็น true หากต้องการให้มีระบบใส่ Key ก่อนเข้าใช้งาน
})

-- สร้างแท็บเมนู (Tab)
local MainTab = Window:CreateTab("ฟังก์ชันหลัก", 4483362458) -- เลขคือ Icon ID

-- สร้างหัวข้อในแท็บ
MainTab:CreateSection("ปรับแต่งตัวละคร")

-- ปุ่มสวิตช์เปิด/ปิด: วิ่งเร็ว
local WalkSpeedToggle = MainTab:CreateToggle({
   Name = "วิ่งเร็ว (WalkSpeed 100)",
   CurrentValue = false,
   Flag = "SpeedToggle",
   Callback = function(Value)
      if Value then
         game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 100
      else
         game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 16 -- ค่าปกติ
      end
   end,
})

-- ปุ่มสวิตช์เปิด/ปิด: กระโดดสูง
local JumpPowerToggle = MainTab:CreateToggle({
   Name = "กระโดดสูง (JumpPower 120)",
   CurrentValue = false,
   Flag = "JumpToggle",
   Callback = function(Value)
      if Value then
         game.Players.LocalPlayer.Character.Humanoid.UseJumpPower = true
         game.Players.LocalPlayer.Character.Humanoid.JumpPower = 120
      else
         game.Players.LocalPlayer.Character.Humanoid.JumpPower = 50 -- ค่าปกติ
      end
   end,
})

-- สร้างหัวข้อใหม่
MainTab:CreateSection("คำสั่งทั่วไป")

-- ปุ่มกดทำงานทันที (Button)
local TeleportButton = MainTab:CreateButton({
   Name = "ส่งข้อความแจ้งเตือน",
   Callback = function()
      Rayfield:Notify({
         Title = "แจ้งเตือน",
         Content = "คุณได้กดปุ่มแล้ว!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

-- แจ้งเตือนเมื่อโหลดสคริปต์เสร็จสิ้น
Rayfield:Notify({
   Title = "สคริปต์พร้อมใช้งาน!",
   Content = "โหลดเมนูสำเร็จแล้ว กด K เพื่อ ซ่อน/แสดง เมนูได้",
   Duration = 5,
   Image = 4483362458,
})
