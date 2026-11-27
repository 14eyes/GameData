require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702719Trigger = class("Q702719Trigger", GadgetActorProxy)
Q702719Trigger.defaultAlias = "Q702719Trigger"
local Q7027ClientConfig = require("Quest/Client/Q7027ClientConfig")

local this
local subIDs = Q7027ClientConfig.SubIDs
local datas = Q7027ClientConfig.Datas
local npcs = Q7027ClientConfig.Npcs
local points = Q7027ClientConfig.Points

function Q702719Trigger:OnPostDataPrepare()
    print("Q702719Trigger - OnPostDataPrepare")
    this = self
end

function Q702719Trigger:OnPostComponentPrepare()
    print("Q702719Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(5, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7027)
end

function Q702719Trigger:TriggerIn()
    print("Q702719Trigger - TriggerIn")
    globalActor:PlayerEnterDungeon(7, 1349, false, nil, 0)
end

function Q702719Trigger:PreTriggerIn()
    print("Q702719Trigger - PreTriggerIn")
end

function Q702719Trigger:LightUpTriggerIn()
    print("Q702719Trigger - LightUpTriggerIn")
end

function Q702719Trigger:TriggerOut()
    print("Q702719Trigger - TriggerOut")
end

return Q702719Trigger
