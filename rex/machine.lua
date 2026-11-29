-- machine.lua: tells which machine this is, and loads its settings.
--
-- The name is the first label of the server's Tailscale hostname (set it in
-- Rex.app's Tailnet Hostname on macOS, or with --tailscale-hostname on Linux),
-- or the short host name when Tailscale is off.
--
-- machines/<name>.lua may return a table that overrides `defaults`, e.g.
--
--     return { projects = { worktrees = "~/work/.worktrees" } }
--
-- A machine with no file uses the defaults, so a new machine needs no code.

local M = {}

local defaults = {
	-- Options for require("projects").setup. ~/src is laid out ghq-style as
	-- <host>/<owner>/<repo>.
	projects = {
		worktrees = "~/.rex-worktrees",
		roots = { { path = "~/src", depth = 3 } },
	},
}

-- tailnet_name returns "studio" for studio.tailXXXX.ts.net, or nil while
-- built-in Tailscale is off or not up yet.
local function tailnet_name()
	local ok, status = pcall(rex.call, "server.status", {})
	if not ok or type(status) ~= "table" or type(status.tailscale) ~= "table" then
		return nil
	end
	local dns = status.tailscale.dns_name
	if type(dns) ~= "string" or dns == "" then
		return nil
	end
	return dns:match("^[^.]+")
end

-- host_name returns the host name up to its first dot.
local function host_name()
	local r = rex.exec({ "uname", "-n" })
	if r ~= nil and r.ok then
		local out = r.stdout:gsub("%s+$", "")
		return out:match("^[^.]+")
	end
	return nil
end

-- merge copies over's keys onto base. Tables with string keys are merged a
-- level down; lists (like roots) are replaced whole.
local function merge(base, over)
	for k, v in pairs(over) do
		if type(v) == "table" and type(base[k]) == "table" and v[1] == nil and next(v) ~= nil then
			merge(base[k], v)
		else
			base[k] = v
		end
	end
	return base
end

local function copy(t)
	local out = {}
	for k, v in pairs(t) do
		out[k] = type(v) == "table" and copy(v) or v
	end
	return out
end

-- load_profile returns the defaults with machines/<name>.lua on top, and the
-- file it read (nil when there is none).
local function load_profile(name)
	local settings = copy(defaults)
	if name == nil then
		return settings, nil
	end
	local base = os.getenv("XDG_CONFIG_HOME")
	if base == nil or base == "" then
		base = (os.getenv("HOME") or "") .. "/.config"
	end
	local path = base .. "/rex/machines/" .. name .. ".lua"
	local f = io.open(path, "r")
	if f == nil then
		return settings, nil
	end
	f:close()
	-- An error in the file is logged, not raised, so the action still runs.
	local ok, layer = pcall(dofile, path)
	if not ok then
		rex.log("warn", "machine: " .. path .. ": " .. tostring(layer))
		return settings, nil
	end
	if type(layer) ~= "table" then
		rex.log("warn", "machine: " .. path .. " did not return a table")
		return settings, nil
	end
	return merge(settings, layer), path
end

-- M.defaults are the settings before any machine file, for use while
-- init.lua loads.
M.defaults = copy(defaults)

-- M.get returns this machine's name and settings. The server API (and so
-- the Tailscale name) can't be called while init.lua loads, only from an
-- action, so call this from an action. A Tailscale name is kept; a host name
-- fallback is looked up again next time, in case Tailscale was still
-- starting.
local cached = nil
function M.get()
	if cached ~= nil then
		return cached.name, cached.settings
	end
	local tailnet = tailnet_name()
	local name = tailnet or host_name()
	local settings, file = load_profile(name)
	rex.log("info", "machine: " .. tostring(name) .. " (" .. (file or "defaults") .. ")")
	if tailnet ~= nil then
		cached = { name = name, settings = settings }
	end
	return name, settings
end

return M
