require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q77304FinishTrigger = class("Q77304FinishTrigger", GadgetActorProxy)
Q77304FinishTrigger.defaultAlias = "Q77304FinishTrigger"
local Q77304ClientConfig = require("Quest/Client/Q77304ClientConfig")

local this
local subIDs = Q77304ClientConfig.SubIDs
local datas = Q77304ClientConfig.Datas
local npcs = Q77304ClientConfig.Npcs
local points = Q77304ClientConfig.Points

function Q77304FinishTrigger:OnPostDataPrepare()
    print("Q77304FinishTrigger - OnPostDataPrepare")
    this = self
end

function Q77304FinishTrigger:OnPostComponentPrepare()
    print("Q77304FinishTrigger - OnPostComponentPrepare")
    this:AddComponentTrigger(40, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77304)
end

function Q77304FinishTrigger:TriggerIn()
    print("Q77304FinishTrigger - TriggerIn")
end

function Q77304FinishTrigger:PreTriggerIn()
    print("Q77304FinishTrigger - PreTriggerIn")
end

function Q77304FinishTrigger:LightUpTriggerIn()
    print("Q77304FinishTrigger - LightUpTriggerIn")
end

function Q77304FinishTrigger:TriggerOut()
    print("Q77304FinishTrigger - TriggerOut")
    actorMgr:GetActor("77304"):SafeDestroyQuestNpc(npcs.Npc3753.alias, 3)
    this:DestroySelf()
end

return Q77304FinishTrigger
