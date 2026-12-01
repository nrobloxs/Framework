--!strict
local RunService = game:GetService("RunService")

local ActionRecord = {}

local function assertServer(method: string)
	assert(RunService:IsServer(), `ActionRecord.{method} can only be called from the server`)
end

local function assertName(name: any)
	assert(typeof(name) == "string", `ActionRecord: expected string name, got {typeof(name)}`)
end

function ActionRecord.Init(self: ActionRecord, action_record: { string? }?)
	assertServer("Init")
	self.Actions = table.clone(action_record) or {}
end

-- Server only.
function ActionRecord.Add(self: ActionRecord, name: string): boolean
	assertServer("Add")
	assertName(name)
	if table.find(self.Actions, name) then
		warn(`action: {name} is already registered`)
		return false
	end
	table.insert(self.Actions, name)
	return true
end

-- Server only.
function ActionRecord.Remove(self: ActionRecord, name: string): boolean
	assertServer("Remove")
	assertName(name)
	local index = table.find(self.Actions, name)
	if not index then
		warn(`action: {name} is NOT registered`)
		return false
	end
	table.remove(self.Actions, index)
	return true
end

-- Server and client.
function ActionRecord.Get(self: ActionRecord, name: string): string?
	assertServer("Get")
	assertName(name)
	local index = table.find(self.Actions, name)
	return if index then self.Actions[index] else nil
end

type ActionRecord = typeof(ActionRecord) & {
	Actions: { string? },
}

return ActionRecord
