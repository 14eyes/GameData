require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703740Trigger = class("Q703740Trigger", GadgetActorProxy)
Q703740Trigger.defaultAlias = "Q703740Trigger"
local Q7037ClientConfig = require("Quest/Client/Q7037ClientConfig")

local this
local subIDs = Q7037ClientConfig.SubIDs
local datas = Q7037ClientConfig.Datas
local npcs = Q7037ClientConfig.Npcs
local points = Q7037ClientConfig.Points

function Q703740Trigger:OnPostDataPrepare()
    print("Q703740Trigger - OnPostDataPrepare")
    this = self
end

function Q703740Trigger:OnPostComponentPrepare()
    print("Q703740Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(30, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7037)
end

function Q703740Trigger:TriggerIn()
    print("Q703740Trigger - TriggerIn")
    local actor = actorMgr:GetActor("7037")
    local questGlobalVar = self:GetQuestGlobalVar(703703)
    if questGlobalVar == 0 then
        actor:PlayerEnterDungeonWithData(12, 177, 703740, 1, datas.PlayerEnterDungeonDatablack, nil, nil)
    elseif questGlobalVar == 2 then
        actor:PlayerEnterDungeonWithData(12, 177, 703740, 3, datas.PlayerEnterDungeonDatablack, nil, nil)
    elseif questGlobalVar == 3 then
        actor:PlayerEnterDungeonWithData(12, 177, 703740, 2, datas.PlayerEnterDungeonDatablack, nil, nil)
    end

    this:DestroySelf()
end

function Q703740Trigger:PreTriggerIn()
    print("Q703740Trigger - PreTriggerIn")
end

function Q703740Trigger:LightUpTriggerIn()
    print("Q703740Trigger - LightUpTriggerIn")
end

function Q703740Trigger:TriggerOut()
    print("Q703740Trigger - TriggerOut")
end

return Q703740Trigger
