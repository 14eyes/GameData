require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702319_TriggerIn = class("Q702319_TriggerIn", GadgetActorProxy)
Q702319_TriggerIn.defaultAlias = "Q702319_TriggerIn"
local Q7023ClientConfig = require("Quest/Client/Q7023ClientConfig")

local this
local subIDs = Q7023ClientConfig.SubIDs
local datas = Q7023ClientConfig.Datas
local npcs = Q7023ClientConfig.Npcs
local points = Q7023ClientConfig.Points

function Q702319_TriggerIn:OnPostDataPrepare()
    print("Q702319_TriggerIn - OnPostDataPrepare")
    this = self
end

function Q702319_TriggerIn:OnPostComponentPrepare()
    print("Q702319_TriggerIn - OnPostComponentPrepare")
    this:AddComponentTrigger(250, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7023)
end

function Q702319_TriggerIn:TriggerIn()
    print("Q702319_TriggerIn - TriggerIn")
end

function Q702319_TriggerIn:PreTriggerIn()
    print("Q702319_TriggerIn - PreTriggerIn")
end

function Q702319_TriggerIn:LightUpTriggerIn()
    print("Q702319_TriggerIn - LightUpTriggerIn")
    actorMgr:GetActor("7023"):ShowBlackScreenWithDialogText(0, 2, 0.5, function(arg1)
        actorMgr:GetActor("7023"):PlayerEnterDungeonByData({entrySceneId = 20374, pointId = 20374004, dungeonId = 1355, questId = 702319, questPointCfgId = 1}, datas.__EmbedClientConfig_21, nil, nil)
    end, nil, nil, 0, true, true)
end

function Q702319_TriggerIn:TriggerOut()
    print("Q702319_TriggerIn - TriggerOut")
end

return Q702319_TriggerIn
