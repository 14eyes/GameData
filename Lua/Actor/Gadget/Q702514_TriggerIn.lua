require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702514_TriggerIn = class("Q702514_TriggerIn", GadgetActorProxy)
Q702514_TriggerIn.defaultAlias = "Q702514_TriggerIn"
local Q7025ClientConfig = require("Quest/Client/Q7025ClientConfig")

local this
local subIDs = Q7025ClientConfig.SubIDs
local datas = Q7025ClientConfig.Datas
local npcs = Q7025ClientConfig.Npcs
local points = Q7025ClientConfig.Points

function Q702514_TriggerIn:OnPostDataPrepare()
    print("Q702514_TriggerIn - OnPostDataPrepare")
    this = self
end

function Q702514_TriggerIn:OnPostComponentPrepare()
    print("Q702514_TriggerIn - OnPostComponentPrepare")
    this:AddComponentTrigger(50, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7025)
end

function Q702514_TriggerIn:TriggerIn()
    print("Q702514_TriggerIn - TriggerIn")
    actorMgr:GetActor("7025"):PlayCutsceneIndex(70251401, function(arg1)
        actorUtils.FinishQuestWithParam({false}, {702514})
    end, nil, nil, false)

    this:DestroySelf()
end

function Q702514_TriggerIn:PreTriggerIn()
    print("Q702514_TriggerIn - PreTriggerIn")
end

function Q702514_TriggerIn:LightUpTriggerIn()
    print("Q702514_TriggerIn - LightUpTriggerIn")
end

function Q702514_TriggerIn:TriggerOut()
    print("Q702514_TriggerIn - TriggerOut")
end

return Q702514_TriggerIn
