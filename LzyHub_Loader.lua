-- Lzy Hub — Loader GitHub
-- Loader ini sudah diarahkan ke repo GitHub kamu (muhawalrajab-glitch/Lzu-hub).
-- Kalau nanti ganti repo, cukup ubah baris REPO di bawah.
local REPO   = "muhawalrajab-glitch/Lzu-hub"
local BRANCH = "main"
local FILE   = "lzyhub.txt"

local function notify(msg)
	pcall(function()
		game:GetService("StarterGui"):SetCore("SendNotification", {
			Title = "Lzy Hub",
			Text = msg,
			Duration = 5,
		})
	end)
	warn("[Lzy Hub] " .. tostring(msg))
end

local urls = {
	"https://raw.githubusercontent.com/" .. REPO .. "/" .. BRANCH .. "/" .. FILE,
	"https://cdn.jsdelivr.net/gh/" .. REPO .. "@" .. BRANCH .. "/" .. FILE,
	"https://raw.githack.com/" .. REPO .. "/" .. BRANCH .. "/" .. FILE,
}

local src, lastErr
for _, url in ipairs(urls) do
	local ok, body = pcall(function()
		return game:HttpGet(url .. "?t=" .. tostring(os.time()), true)
	end)
	if ok and type(body) == "string" and #body > 1000 then
		src = body
		break
	end
	lastErr = body
end

if not src then
	warn("[Lzy Hub] " .. tostring(lastErr))
	notify("Gagal ambil script dari GitHub, cek link repo-nya.")
	return
end

local fn, err = loadstring(src, "LzyHub")
if not fn then
	warn("[Lzy Hub] " .. tostring(err))
	notify("Script corrupt, coba jalankan ulang.")
	return
end

local ok, e = pcall(fn)
if not ok then
	warn("[Lzy Hub] " .. tostring(e))
end
