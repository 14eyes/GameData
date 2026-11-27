require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702323_TriggerIn = class("Q702323_TriggerIn", GadgetActorProxy)
Q702323_TriggerIn.defaultAlias = "Q702323_TriggerIn"
local Q7023ClientConfig = require("Quest/Client/Q7023ClientConfig")

local this
local subIDs = Q7023ClientConfig.SubIDs
local datas = Q7023ClientConfig.Datas
local npcs = Q7023ClientConfig.Npcs
local points = Q7023ClientConfig.Points

function Q702323_TriggerIn:OnPostDataPrepare()
    print("Q702323_TriggerIn - OnPostDataPrepare")
    this = self
end

function Q702323_TriggerIn:OnPostComponentPrepare()
    print("Q702323_TriggerIn - OnPostComponentPrepare")
    this:AddComponentTrigger(40, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7023)
end

function Q702323_TriggerIn:TriggerIn()
    print("Q702323_TriggerIn - TriggerIn")
    actorMgr:GetActor("7023"):PlayCutsceneIndex(70232301, function(arg1)
        actorUtils.FinishQuestWithParam({false}, {702323})
    end, nil, nil, false)

    this:DestroySelf()
end

function Q702323_TriggerIn:PreTriggerIn()
    print("Q702323_TriggerIn - PreTriggerIn")
end

function Q702323_TriggerIn:LightUpTriggerIn()
    print("Q702323_TriggerIn - LightUpTriggerIn")
end

function Q702323_TriggerIn:TriggerOut()
    print("Q702323_TriggerIn - TriggerOut")
end

return Q702323_TriggerIn
