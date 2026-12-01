--!strict
local RunService = game:GetService("RunService")

local ActionRecord = {
	Actions = {} :: { string },
}

local function assertServer(method: string)
	assert(RunService:IsServer(), `ActionRecord.{method} can only be called from the server`)
end

local function assertName(name: any)
	assert(typeof(name) == "string", `ActionRecord: expected string name, got {typeof(name)}`)
end

-- Server only.
function ActionRecord.Add(name: string): boolean
	assertServer("Add")
	assertName(name)
	if table.find(ActionRecord.Actions, name) then
		warn(`action: {name} is already registered`)
		return false
	end
	table.insert(ActionRecord.Actions, name)
	return true
end

-- Server only.
function ActionRecord.Remove(name: string): boolean
	assertServer("Remove")
	assertName(name)
	local index = table.find(ActionRecord.Actions, name)
	if not index then
		warn(`action: {name} is NOT registered`)
		return false
	end
	table.remove(ActionRecord.Actions, index)
	return true
end

-- Server and client.
function ActionRecord.Get(name: string): string?
	assertServer("Get")
	assertName(name)
	local index = table.find(ActionRecord.Actions, name)
	return if index then ActionRecord.Actions[index] else nil
end

return ActionRecord
