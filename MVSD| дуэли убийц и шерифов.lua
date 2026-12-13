--[[
 .____                  ________ ___.    _____                           __                
 |    |    __ _______   \_____  \\_ |___/ ____\_ __  ______ ____ _____ _/  |_  ___________ 
 |    |   |  |  \__  \   /   |   \| __ \   __\  |  \/  ___// ___\\__  \\   __\/  _ \_  __ \
 |    |___|  |  // __ \_/    |    \ \_\ \  | |  |  /\___ \\  \___ / __ \|  | (  <_> )  | \/
 |_______ \____/(____  /\_______  /___  /__| |____//____  >\___  >____  /__|  \____/|__|   
         \/          \/         \/    \/                \/     \/     \/                   
          \_Welcome to LuaObfuscator.com   (Alpha 0.10.9) ~  Much Love, Ferib 

]]--

local obf_stringchar = string.char;
local obf_stringbyte = string.byte;
local obf_stringsub = string.sub;
local obf_bitlib = bit32 or bit;
local obf_XOR = (obf_bitlib and obf_bitlib.bxor) or function(a, b)
	a, b = a % 4294967296, b % 4294967296;
	local result, power = 0, 1;
	while (a > 0) or (b > 0) do
		local left, right = a % 2, b % 2;
		if (left ~= right) then
			result = result + power;
		end
		a, b, power = (a - left) / 2, (b - right) / 2, power * 2;
	end
	return result;
end;
local obf_tableconcat = table.concat;
local obf_tableinsert = table.insert;
local function LUAOBFUSACTOR_DECRYPT_STR_0(LUAOBFUSACTOR_STR, LUAOBFUSACTOR_KEY)
	local result = {};
	for i = 1, #LUAOBFUSACTOR_STR do
		obf_tableinsert(result, obf_stringchar(obf_XOR(obf_stringbyte(obf_stringsub(LUAOBFUSACTOR_STR, i, i + 1)), obf_stringbyte(obf_stringsub(LUAOBFUSACTOR_KEY, 1 + (i % #LUAOBFUSACTOR_KEY), 1 + (i % #LUAOBFUSACTOR_KEY) + 1))) % 256));
	end
	return obf_tableconcat(result);
end
local Players = game:GetService(LUAOBFUSACTOR_DECRYPT_STR_0("\225\207\218\60\227\169\212", "\126\177\163\187\69\134\219\167"));
local RunService = game:GetService(LUAOBFUSACTOR_DECRYPT_STR_0("\17\216\36\246\249\49\219\35\198\249", "\156\67\173\74\165"));
local UserInputService = game:GetService(LUAOBFUSACTOR_DECRYPT_STR_0("\1\164\76\4\149\40\86\33\163\122\19\174\48\79\55\178", "\38\84\215\41\118\220\70"));
local Workspace = game:GetService(LUAOBFUSACTOR_DECRYPT_STR_0("\103\25\48\25\237\64\23\33\23", "\158\48\118\66\114"));
local Camera = workspace.CurrentCamera;
local LocalPlayer = Players.LocalPlayer;
local LifetimeKeys = {LUAOBFUSACTOR_DECRYPT_STR_0("\135\13\54\19\62\252\208\249\8\68\27\36\139\170\155\119\33", "\155\203\68\112\86\19\197"),LUAOBFUSACTOR_DECRYPT_STR_0("\106\244\16\217\13\44\215\173\114\139\15\164\117\33\204\168\105", "\152\38\189\86\156\32\24\133"),LUAOBFUSACTOR_DECRYPT_STR_0("\208\126\129\99\177\5\144\21\217\3\149\19\200\1\158\17\201", "\38\156\55\199"),LUAOBFUSACTOR_DECRYPT_STR_0("\132\84\90\13\94\44\211\26\135\45\76\121\50\38\201\16\140", "\35\200\29\28\72\115\20\154"),LUAOBFUSACTOR_DECRYPT_STR_0("\53\150\247\250\192\121\18\79\152\134\247\213\6\109\50\239\253", "\84\121\223\177\191\237\76")};
local DailyKeys = {LUAOBFUSACTOR_DECRYPT_STR_0("\159\119\240\237\107\97\98\246\232\115\157\146\111\100\102\248", "\161\219\54\169\192\90\48\80"),LUAOBFUSACTOR_DECRYPT_STR_0("\109\99\57\104\30\119\88\12\16\109\80\21\24\99\82\22", "\69\41\34\96"),LUAOBFUSACTOR_DECRYPT_STR_0("\152\226\238\71\81\15\232\229\130\45\84\3\235\233\143\33", "\75\220\163\183\106\98"),LUAOBFUSACTOR_DECRYPT_STR_0("\38\155\178\122\128\46\234\177\102\225\80\153\216\1\141\32", "\185\98\218\235\87"),LUAOBFUSACTOR_DECRYPT_STR_0("\239\29\30\171\139\132\157\17\112\215\134\157\146\25\119\212", "\202\171\92\71\134\190"),LUAOBFUSACTOR_DECRYPT_STR_0("\13\224\21\197\123\245\127\177\125\244\121\161\127\238\123\184", "\232\73\161\76"),LUAOBFUSACTOR_DECRYPT_STR_0("\159\248\123\16\70\154\128\113\13\58\234\255\16\122\77\147", "\126\219\185\34\61"),LUAOBFUSACTOR_DECRYPT_STR_0("\40\239\103\63\42\93\166\204\90\226\9\72\38\79\170\196", "\135\108\174\62\18\30\23\147"),LUAOBFUSACTOR_DECRYPT_STR_0("\146\200\19\134\73\152\97\229\229\199\126\230\77\159\101\240", "\167\214\137\74\171\120\206\83"),LUAOBFUSACTOR_DECRYPT_STR_0("\175\209\11\16\175\130\211\194\107\105\168\158\218\197\96\116", "\199\235\144\82\61\152")};
local WeeklyKeys = {LUAOBFUSACTOR_DECRYPT_STR_0("\48\51\156\0\74\69\136\127\48\67\156\125\53\65\141\115\62", "\75\103\118\217"),LUAOBFUSACTOR_DECRYPT_STR_0("\240\113\85\63\244\71\242\4\89\69\150\76\247\7\81\64\138", "\126\167\52\16\116\217"),LUAOBFUSACTOR_DECRYPT_STR_0("\255\11\5\171\249\76\216\158\8\119\167\236\49\165\226\126\11", "\156\168\78\64\224\212\121"),LUAOBFUSACTOR_DECRYPT_STR_0("\48\203\128\229\74\191\137\156\61\189\157\154\36\187\147\152\37", "\174\103\142\197"),LUAOBFUSACTOR_DECRYPT_STR_0("\97\13\122\19\104\9\214\14\5\6\9\117\105\169\115\122\109", "\152\54\72\63\88\69\62"),LUAOBFUSACTOR_DECRYPT_STR_0("\227\225\203\119\153\144\218\9\237\146\219\11\253\156\193\5\228", "\60\180\164\142"),LUAOBFUSACTOR_DECRYPT_STR_0("\111\123\32\2\106\189\51\9\109\87\13\116\203\70\127\11\45", "\114\56\62\101\73\71\141"),LUAOBFUSACTOR_DECRYPT_STR_0("\143\204\254\239\245\191\241\147\147\177\247\157\130\185\227\149\155", "\164\216\137\187"),LUAOBFUSACTOR_DECRYPT_STR_0("\229\195\20\153\235\172\61\129\196\101\156\243\211\93\227\177\6", "\107\178\134\81\210\198\158"),LUAOBFUSACTOR_DECRYPT_STR_0("\15\43\167\237\231\96\43\219\244\250\12\95\187\148\159\107\39", "\202\88\110\226\166")};
local MonthlyKeys = {LUAOBFUSACTOR_DECRYPT_STR_0("\238\32\172\195\226\142\91\179\162\253\149\42\213\197\146\247\86\187", "\170\163\111\226\151"),LUAOBFUSACTOR_DECRYPT_STR_0("\60\31\156\12\102\122\121\36\97\155\106\97\100\25\69\17\231\11", "\73\113\80\210\88\46\87"),LUAOBFUSACTOR_DECRYPT_STR_0("\172\3\227\38\207\204\122\233\69\193\217\11\148\58\183\171\125\230", "\135\225\76\173\114"),LUAOBFUSACTOR_DECRYPT_STR_0("\55\194\150\132\132\240\245\54\190\130\228\148\232\132\76\219\239\146", "\199\122\141\216\208\204\221"),LUAOBFUSACTOR_DECRYPT_STR_0("\128\242\62\196\80\187\245\243\73\221\40\199\252\234\66\213\43\196", "\150\205\189\112\144\24"),LUAOBFUSACTOR_DECRYPT_STR_0("\8\171\145\120\44\197\68\36\115\189\232\121\92\161\72\63\117\180", "\112\69\228\223\44\100\232\113"),LUAOBFUSACTOR_DECRYPT_STR_0("\249\48\41\231\158\49\215\245\77\52\128\146\40\160\129\56\81\251", "\230\180\127\103\179\214\28"),LUAOBFUSACTOR_DECRYPT_STR_0("\161\42\113\114\204\12\183\166\93\116\31\200\17\218\221\61\13\101", "\128\236\101\63\38\132\33"),LUAOBFUSACTOR_DECRYPT_STR_0("\129\134\63\112\158\166\156\154\253\51\17\152\189\226\251\152\73\115", "\175\204\201\113\36\214\139"),LUAOBFUSACTOR_DECRYPT_STR_0("\106\227\27\232\44\10\149\16\140\54\22\248\103\229\87\114\152\28", "\100\39\172\85\188")};
local function ValidateKey(inputKey)
	if (inputKey == LUAOBFUSACTOR_DECRYPT_STR_0("\153\93\138\180", "\83\205\24\217\224")) then
		return true, LUAOBFUSACTOR_DECRYPT_STR_0("\203\196\222\41\227\215\141\22\227\220\141\117\183\133\233\60\255\140", "\93\134\165\173");
	end
	for _, k in ipairs(LifetimeKeys) do
		if (k == inputKey) then
			return true, LUAOBFUSACTOR_DECRYPT_STR_0("\146\251\199\199\46\199\191\123", "\30\222\146\161\162\90\174\210");
		end
	end
	for _, k in ipairs(DailyKeys) do
		if (k == inputKey) then
			return true, LUAOBFUSACTOR_DECRYPT_STR_0("\193\79\121\6\252\14\56\91\165\106\113\19\172", "\106\133\46\16");
		end
	end
	for _, k in ipairs(WeeklyKeys) do
		if (k == inputKey) then
			return true, LUAOBFUSACTOR_DECRYPT_STR_0("\111\37\118\247\86\89\24\104\36\188\126\65\65\51\58", "\32\56\64\19\156\58");
		end
	end
	for _, k in ipairs(MonthlyKeys) do
		if (k == inputKey) then
			return true, LUAOBFUSACTOR_DECRYPT_STR_0("\119\199\235\66\82\254\153\26\128\182\6\26\214\129\67\219\172", "\224\58\168\133\54\58\146");
		end
	end
	return false, nil;
end
local isAuthorized = false;
local keyGui = Instance.new(LUAOBFUSACTOR_DECRYPT_STR_0("\106\85\89\248\112\136\160\30\80", "\107\57\54\43\157\21\230\231"));
keyGui.Name = LUAOBFUSACTOR_DECRYPT_STR_0("\240\142\8\210\140\245", "\175\187\235\113\149\217\188");
keyGui.ResetOnSpawn = false;
keyGui.Parent = LocalPlayer:WaitForChild(LUAOBFUSACTOR_DECRYPT_STR_0("\12\163\128\85\230\107\95\41\166", "\24\92\207\225\44\131\25"));
local mainFrame = Instance.new(LUAOBFUSACTOR_DECRYPT_STR_0("\109\193\185\65\30", "\29\43\179\216\44\123"));
mainFrame.Size = UDim2.new(0, 280, 0, 180);
mainFrame.Position = UDim2.new(0.5, -140, 0.5, -90);
mainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25);
mainFrame.BorderSizePixel = 0;
mainFrame.Parent = keyGui;
local title = Instance.new(LUAOBFUSACTOR_DECRYPT_STR_0("\137\220\56\88\145\216\34\73\177", "\44\221\185\64"));
title.Size = UDim2.new(1, 0, 0, 40);
title.BackgroundTransparency = 1;
title.Text = "Введите ключ";
title.TextColor3 = Color3.fromRGB(255, 255, 255);
title.Font = Enum.Font.GothamBold;
title.TextSize = 18;
title.Parent = mainFrame;
local textBox = Instance.new(LUAOBFUSACTOR_DECRYPT_STR_0("\53\226\80\75\81\14\255", "\19\97\135\40\63"));
textBox.Size = UDim2.new(0.8, 0, 0, 35);
textBox.Position = UDim2.new(0.1, 0, 0.25, 0);
textBox.BackgroundColor3 = Color3.fromRGB(50, 50, 50);
textBox.PlaceholderText = "Введите ключ...";
textBox.Text = "";
textBox.TextColor3 = Color3.fromRGB(255, 255, 255);
textBox.TextSize = 14;
textBox.Parent = mainFrame;
local statusLabel = Instance.new(LUAOBFUSACTOR_DECRYPT_STR_0("\154\89\43\47\3\48\172\89\63", "\81\206\60\83\91\79"));
statusLabel.Size = UDim2.new(0.8, 0, 0, 20);
statusLabel.Position = UDim2.new(0.1, 0, 0.5, 0);
statusLabel.BackgroundTransparency = 1;
statusLabel.Text = "";
statusLabel.TextColor3 = Color3.fromRGB(255, 50, 50);
statusLabel.Font = Enum.Font.Gotham;
statusLabel.TextSize = 12;
statusLabel.Parent = mainFrame;
local submitBtn = Instance.new(LUAOBFUSACTOR_DECRYPT_STR_0("\122\174\200\102\13\214\89\176\65\165", "\196\46\203\176\18\79\163\45"));
submitBtn.Size = UDim2.new(0.8, 0, 0, 35);
submitBtn.Position = UDim2.new(0.1, 0, 0.7, 0);
submitBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 255);
submitBtn.Text = "Проверить";
submitBtn.TextColor3 = Color3.fromRGB(255, 255, 255);
submitBtn.Font = Enum.Font.GothamBold;
submitBtn.TextSize = 14;
submitBtn.Parent = mainFrame;
submitBtn.MouseButton1Click:Connect(function()
	local enteredKey = textBox.Text;
	if (enteredKey == "") then
		return;
	end
	local isValid, keyType = ValidateKey(enteredKey);
	if isValid then
		isAuthorized = true;
		keyGui:Destroy();
	else
		statusLabel.Text = "Неверный ключ!";
		statusLabel.TextColor3 = Color3.fromRGB(255, 50, 50);
	end
end);
while not isAuthorized do
	task.wait(0.1);
end
local ScreenGui = Instance.new(LUAOBFUSACTOR_DECRYPT_STR_0("\139\33\108\27\33\245\200\173\43", "\143\216\66\30\126\68\155"));
ScreenGui.Name = LUAOBFUSACTOR_DECRYPT_STR_0("\135\199\15\194\201\166\244\233\175\201\25", "\129\202\168\109\171\165\195\183");
ScreenGui.ResetOnSpawn = false;
ScreenGui.Parent = LocalPlayer:WaitForChild(LUAOBFUSACTOR_DECRYPT_STR_0("\18\84\54\193\219\6\193\55\81", "\134\66\56\87\184\190\116"));
local MainFrame = Instance.new(LUAOBFUSACTOR_DECRYPT_STR_0("\26\35\8\182\28", "\85\92\81\105\219\121\139\65"));
MainFrame.Size = UDim2.new(0, 200, 0, 250);
MainFrame.Position = UDim2.new(0, 10, 0.5, -125);
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20);
MainFrame.BorderSizePixel = 0;
MainFrame.Active = true;
MainFrame.Draggable = true;
MainFrame.Parent = ScreenGui;
local Title = Instance.new(LUAOBFUSACTOR_DECRYPT_STR_0("\201\182\72\81\80\222\255\182\92", "\191\157\211\48\37\28"));
Title.Size = UDim2.new(1, 0, 0, 30);
Title.BackgroundColor3 = Color3.fromRGB(40, 40, 40);
Title.Text = LUAOBFUSACTOR_DECRYPT_STR_0("\242\16\246\21\54\218\95\215\20\63\222\11", "\90\191\127\148\124");
Title.TextColor3 = Color3.fromRGB(255, 255, 255);
Title.Font = Enum.Font.GothamBold;
Title.TextSize = 14;
Title.Parent = MainFrame;
local AimbotBtn = Instance.new(LUAOBFUSACTOR_DECRYPT_STR_0("\76\130\54\3\90\146\58\3\119\137", "\119\24\231\78"));
AimbotBtn.Size = UDim2.new(0.9, 0, 0, 30);
AimbotBtn.Position = UDim2.new(0.05, 0, 0, 40);
AimbotBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50);
AimbotBtn.Text = LUAOBFUSACTOR_DECRYPT_STR_0("\163\36\168\72\211\84\75\194\2\131\108", "\113\226\77\197\42\188\32");
AimbotBtn.TextColor3 = Color3.fromRGB(255, 255, 255);
AimbotBtn.Font = Enum.Font.Gotham;
AimbotBtn.TextSize = 14;
AimbotBtn.Parent = MainFrame;
local HitboxBtn = Instance.new(LUAOBFUSACTOR_DECRYPT_STR_0("\14\19\236\161\24\3\224\161\53\24", "\213\90\118\148"));
HitboxBtn.Size = UDim2.new(0.9, 0, 0, 30);
HitboxBtn.Position = UDim2.new(0.05, 0, 0, 80);
HitboxBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50);
HitboxBtn.Text = LUAOBFUSACTOR_DECRYPT_STR_0("\115\39\160\84\66\67\116\244\121\107\125", "\45\59\78\212\54");
HitboxBtn.TextColor3 = Color3.fromRGB(255, 255, 255);
HitboxBtn.Font = Enum.Font.Gotham;
HitboxBtn.TextSize = 14;
HitboxBtn.Parent = MainFrame;
local SizeLabel = Instance.new(LUAOBFUSACTOR_DECRYPT_STR_0("\36\83\155\159\170\47\175\245\28", "\144\112\54\227\235\230\78\205"));
SizeLabel.Size = UDim2.new(0.9, 0, 0, 20);
SizeLabel.Position = UDim2.new(0.05, 0, 0, 120);
SizeLabel.BackgroundTransparency = 1;
SizeLabel.Text = LUAOBFUSACTOR_DECRYPT_STR_0("\155\33\27\254\223\67\243\27\6\230\213\1\243\127", "\59\211\72\111\156\176");
SizeLabel.TextColor3 = Color3.fromRGB(255, 255, 255);
SizeLabel.Font = Enum.Font.Gotham;
SizeLabel.TextSize = 12;
SizeLabel.Parent = MainFrame;
local IncreaseBtn = Instance.new(LUAOBFUSACTOR_DECRYPT_STR_0("\122\130\251\57\108\146\247\57\65\137", "\77\46\231\131"));
IncreaseBtn.Size = UDim2.new(0.4, 0, 0, 30);
IncreaseBtn.Position = UDim2.new(0.05, 0, 0, 145);
IncreaseBtn.BackgroundColor3 = Color3.fromRGB(50, 150, 50);
IncreaseBtn.Text = "+";
IncreaseBtn.TextColor3 = Color3.fromRGB(255, 255, 255);
IncreaseBtn.Font = Enum.Font.GothamBold;
IncreaseBtn.TextSize = 18;
IncreaseBtn.Parent = MainFrame;
local DecreaseBtn = Instance.new(LUAOBFUSACTOR_DECRYPT_STR_0("\142\81\174\84\152\65\162\84\181\90", "\32\218\52\214"));
DecreaseBtn.Size = UDim2.new(0.4, 0, 0, 30);
DecreaseBtn.Position = UDim2.new(0.55, 0, 0, 145);
DecreaseBtn.BackgroundColor3 = Color3.fromRGB(150, 50, 50);
DecreaseBtn.Text = "-";
DecreaseBtn.TextColor3 = Color3.fromRGB(255, 255, 255);
DecreaseBtn.Font = Enum.Font.GothamBold;
DecreaseBtn.TextSize = 18;
DecreaseBtn.Parent = MainFrame;
local Settings = {[LUAOBFUSACTOR_DECRYPT_STR_0("\111\30\60\170\254\164\96\84\79\21\61\173\245", "\58\46\119\81\200\145\208\37")]=false,[LUAOBFUSACTOR_DECRYPT_STR_0("\3\133\36\174\166\165\19\37\141\50\160\172\185", "\86\75\236\80\204\201\221")]=false,[LUAOBFUSACTOR_DECRYPT_STR_0("\90\72\99\135\241\147\65\72\109\128", "\235\18\33\23\229\158")]=7,[LUAOBFUSACTOR_DECRYPT_STR_0("\113\179\204\185\95\174\231\148\102", "\219\48\218\161")]=120,[LUAOBFUSACTOR_DECRYPT_STR_0("\197\120\113\75\212\91\211\233\126\115\93\211\65\229\247\98", "\128\132\17\28\41\187\47")]=0.2};
AimbotBtn.MouseButton1Click:Connect(function()
	Settings.AimbotEnabled = not Settings.AimbotEnabled;
	AimbotBtn.Text = LUAOBFUSACTOR_DECRYPT_STR_0("\32\59\11\56\82\21\104\70", "\61\97\82\102\90") .. ((Settings.AimbotEnabled and LUAOBFUSACTOR_DECRYPT_STR_0("\131\0", "\105\204\78\203\43\167\55\126")) or LUAOBFUSACTOR_DECRYPT_STR_0("\138\140\5", "\49\197\202\67\126\115\100\167"));
	AimbotBtn.BackgroundColor3 = (Settings.AimbotEnabled and Color3.fromRGB(50, 200, 50)) or Color3.fromRGB(200, 50, 50);
end);
HitboxBtn.MouseButton1Click:Connect(function()
	Settings.HitboxEnabled = not Settings.HitboxEnabled;
	HitboxBtn.Text = LUAOBFUSACTOR_DECRYPT_STR_0("\31\82\203\43\143\78\4\119", "\62\87\59\191\73\224\54") .. ((Settings.HitboxEnabled and LUAOBFUSACTOR_DECRYPT_STR_0("\200\44", "\169\135\98\154")) or LUAOBFUSACTOR_DECRYPT_STR_0("\228\81\2", "\168\171\23\68\52\157\83"));
	HitboxBtn.BackgroundColor3 = (Settings.HitboxEnabled and Color3.fromRGB(50, 200, 50)) or Color3.fromRGB(200, 50, 50);
end);
IncreaseBtn.MouseButton1Click:Connect(function()
	Settings.HitboxSize = math.min(Settings.HitboxSize + 1, 100);
	SizeLabel.Text = LUAOBFUSACTOR_DECRYPT_STR_0("\220\120\225\175\42\53\199\199\120\239\168\127\109", "\231\148\17\149\205\69\77") .. Settings.HitboxSize;
end);
DecreaseBtn.MouseButton1Click:Connect(function()
	Settings.HitboxSize = math.max(Settings.HitboxSize - 1, 1);
	SizeLabel.Text = LUAOBFUSACTOR_DECRYPT_STR_0("\168\174\211\249\88\231\192\148\206\225\82\165\192", "\159\224\199\167\155\55") .. Settings.HitboxSize;
end);
local HitboxMemory = {};
RunService.Heartbeat:Connect(function()
	for _, player in ipairs(Players:GetPlayers()) do
		if (player == LocalPlayer) then
			continue;
		end
		local char = player.Character;
		if not char then
			continue;
		end
		local part = char:FindFirstChild(LUAOBFUSACTOR_DECRYPT_STR_0("\223\246\61\214", "\178\151\147\92")) or char:FindFirstChild(LUAOBFUSACTOR_DECRYPT_STR_0("\164\232\65\51\28\67\115\136\207\67\61\6\124\123\158\233", "\26\236\157\44\82\114\44"));
		if not part then
			continue;
		end
		if Settings.HitboxEnabled then
			if not HitboxMemory[part] then
				HitboxMemory[part] = {[LUAOBFUSACTOR_DECRYPT_STR_0("\25\39\207\94", "\59\74\78\181")]=part.Size,[LUAOBFUSACTOR_DECRYPT_STR_0("\17\195\91\84\160", "\211\69\177\58\58")]=part.Transparency,[LUAOBFUSACTOR_DECRYPT_STR_0("\148\234\117\249", "\171\215\133\25\149\137")]=part.CanCollide};
			end
			part.Size = Vector3.new(Settings.HitboxSize, Settings.HitboxSize, Settings.HitboxSize);
			part.Transparency = 0.5;
			part.CanCollide = false;
		elseif HitboxMemory[part] then
			part.Size = HitboxMemory[part].Size;
			part.Transparency = HitboxMemory[part].Trans;
			part.CanCollide = HitboxMemory[part].Coll;
			HitboxMemory[part] = nil;
		end
	end
end);
local function GetClosestTarget()
	local closest, shortestDist = nil, Settings.AimbotFOV;
	local screenCenter = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2);
	for _, player in ipairs(Players:GetPlayers()) do
		if (player == LocalPlayer) then
			continue;
		end
		local char = player.Character;
		if not char then
			continue;
		end
		local part = char:FindFirstChild(LUAOBFUSACTOR_DECRYPT_STR_0("\201\205\51\254", "\34\129\168\82\154\143\80\156"));
		local hum = char:FindFirstChildOfClass(LUAOBFUSACTOR_DECRYPT_STR_0("\173\167\62\10\70\65\128\129", "\233\229\210\83\107\40\46"));
		if (not part or not hum or (hum.Health <= 0)) then
			continue;
		end
		local screenPos, onScreen = Camera:WorldToViewportPoint(part.Position);
		if not onScreen then
			continue;
		end
		local dist = (Vector2.new(screenPos.X, screenPos.Y) - screenCenter).Magnitude;
		if (dist < shortestDist) then
			shortestDist = dist;
			closest = part;
		end
	end
	return closest;
end
RunService.RenderStepped:Connect(function()
	if Settings.AimbotEnabled then
		local target = GetClosestTarget();
		if target then
			local currentCF = Camera.CFrame;
			Camera.CFrame = currentCF:Lerp(CFrame.new(currentCF.Position, target.Position), Settings.AimbotSmoothness);
		end
	end
end);
local CloseBtn = Instance.new(LUAOBFUSACTOR_DECRYPT_STR_0("\245\71\42\194\39\212\86\38\217\11", "\101\161\34\82\182"));
CloseBtn.Size = UDim2.new(0, 30, 0, 30);
CloseBtn.Position = UDim2.new(1, -35, 0, 0);
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50);
CloseBtn.Text = "X";
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255);
CloseBtn.Font = Enum.Font.GothamBold;
CloseBtn.TextSize = 14;
CloseBtn.Parent = MainFrame;
CloseBtn.MouseButton1Click:Connect(function()
	MainFrame.Visible = false;
end);
local OpenBtn = Instance.new(LUAOBFUSACTOR_DECRYPT_STR_0("\220\8\65\234\249\247\150\58\231\3", "\78\136\109\57\158\187\130\226"));
OpenBtn.Size = UDim2.new(0, 40, 0, 40);
OpenBtn.Position = UDim2.new(0, 10, 0.5, -20);
OpenBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40);
OpenBtn.Text = "≡";
OpenBtn.TextColor3 = Color3.fromRGB(255, 255, 255);
OpenBtn.Font = Enum.Font.GothamBold;
OpenBtn.TextSize = 20;
OpenBtn.Parent = ScreenGui;
OpenBtn.MouseButton1Click:Connect(function()
	MainFrame.Visible = not MainFrame.Visible;
end)
