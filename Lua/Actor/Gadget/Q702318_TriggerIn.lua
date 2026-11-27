require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702318_TriggerIn = class("Q702318_TriggerIn", GadgetActorProxy)
Q702318_TriggerIn.defaultAlias = "Q702318_TriggerIn"
local Q7023ClientConfig = require("Quest/Client/Q7023ClientConfig")

local this
local subIDs = Q7023ClientConfig.SubIDs
local datas = Q7023ClientConfig.Datas
local npcs = Q7023ClientConfig.Npcs
local points = Q7023ClientConfig.Points

function Q702318_TriggerIn:OnPostDataPrepare()
    print("Q702318_TriggerIn - OnPostDataPrepare")
    this = self
end

function Q702318_TriggerIn:OnPostComponentPrepare()
    print("Q702318_TriggerIn - OnPostComponentPrepare")
    this:AddComponentTrigger(100, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7023)
end

function Q702318_TriggerIn:TriggerIn()
    print("Q702318_TriggerIn - TriggerIn")
    actorMgr:GetActor("7023"):PlayCutsceneIndex(70231801, function(arg1)
        actorUtils.FinishQuestWithParam({false}, {702318})
    end, nil, nil, false)
end

function Q702318_TriggerIn:PreTriggerIn()
    print("Q702318_TriggerIn - PreTriggerIn")
end

function Q702318_TriggerIn:LightUpTriggerIn()
    print("Q702318_TriggerIn - LightUpTriggerIn")
end

function Q702318_TriggerIn:TriggerOut()
    print("Q702318_TriggerIn - TriggerOut")
end

return Q702318_TriggerIn
