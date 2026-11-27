require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q77227TriggerSneakBegin = class("Q77227TriggerSneakBegin", GadgetActorProxy)
Q77227TriggerSneakBegin.defaultAlias = "Q77227TriggerSneakBegin"
local Q77227ClientConfig = require("Quest/Client/Q77227ClientConfig")

local this
local subIDs = Q77227ClientConfig.SubIDs
local datas = Q77227ClientConfig.Datas
local npcs = Q77227ClientConfig.Npcs
local points = Q77227ClientConfig.Points

function Q77227TriggerSneakBegin:OnPostDataPrepare()
    print("Q77227TriggerSneakBegin - OnPostDataPrepare")
    this = self
end

function Q77227TriggerSneakBegin:OnPostComponentPrepare()
    print("Q77227TriggerSneakBegin - OnPostComponentPrepare")
    this:AddComponentTrigger(4, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77227)
end

function Q77227TriggerSneakBegin:TriggerIn()
    print("Q77227TriggerSneakBegin - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7722706})
    this:DestroySelf()
end

function Q77227TriggerSneakBegin:PreTriggerIn()
    print("Q77227TriggerSneakBegin - PreTriggerIn")
end

function Q77227TriggerSneakBegin:LightUpTriggerIn()
    print("Q77227TriggerSneakBegin - LightUpTriggerIn")
end

function Q77227TriggerSneakBegin:TriggerOut()
    print("Q77227TriggerSneakBegin - TriggerOut")
end

return Q77227TriggerSneakBegin
