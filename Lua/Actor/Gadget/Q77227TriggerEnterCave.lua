require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q77227TriggerEnterCave = class("Q77227TriggerEnterCave", GadgetActorProxy)
Q77227TriggerEnterCave.defaultAlias = "Q77227TriggerEnterCave"
local Q77227ClientConfig = require("Quest/Client/Q77227ClientConfig")

local this
local subIDs = Q77227ClientConfig.SubIDs
local datas = Q77227ClientConfig.Datas
local npcs = Q77227ClientConfig.Npcs
local points = Q77227ClientConfig.Points

function Q77227TriggerEnterCave:OnPostDataPrepare()
    print("Q77227TriggerEnterCave - OnPostDataPrepare")
    this = self
end

function Q77227TriggerEnterCave:OnPostComponentPrepare()
    print("Q77227TriggerEnterCave - OnPostComponentPrepare")
    this:AddComponentTrigger(40, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77227)
end

function Q77227TriggerEnterCave:TriggerIn()
    print("Q77227TriggerEnterCave - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7722707})
    this:DestroySelf()
end

function Q77227TriggerEnterCave:PreTriggerIn()
    print("Q77227TriggerEnterCave - PreTriggerIn")
end

function Q77227TriggerEnterCave:LightUpTriggerIn()
    print("Q77227TriggerEnterCave - LightUpTriggerIn")
end

function Q77227TriggerEnterCave:TriggerOut()
    print("Q77227TriggerEnterCave - TriggerOut")
end

return Q77227TriggerEnterCave
