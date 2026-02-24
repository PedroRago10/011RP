-- Compatibility shim for legacy resources that include @vrp/lib/lib.lua.
if type(module) ~= "function" then
	local modules = {}

	function module(Resource,patchs)
		if not patchs then
			patchs = Resource
			Resource = "vrp"
		end

		local key = Resource..patchs
		if modules[key] then
			return modules[key]
		end

		local code = LoadResourceFile(Resource,patchs..".lua")
		if not code then
			return nil
		end

		local chunk = load(code,Resource.."/"..patchs..".lua")
		if not chunk then
			return nil
		end

		local ok, result = pcall(chunk)
		if not ok then
			return nil
		end

		modules[key] = result
		return result
	end
end

module("vrp","lib/Utils")
Proxy = Proxy or module("vrp","lib/Proxy")
Tunnel = Tunnel or module("vrp","lib/Tunnel")
