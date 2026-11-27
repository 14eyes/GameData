require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702708_TriggerIn = class("Q702708_TriggerIn", GadgetActorProxy)
Q702708_TriggerIn.defaultAlias = "Q702708_TriggerIn"
local Q7027ClientConfig = require("Quest/Client/Q7027ClientConfig")

local this
local subIDs = Q7027ClientConfig.SubIDs
local datas = Q7027ClientConfig.Datas
local npcs = Q7027ClientConfig.Npcs
local points = Q7027ClientConfig.Points

function Q702708_TriggerIn:OnPostDataPrepare()
    print("Q702708_TriggerIn - OnPostDataPrepare")
    this = self
end

function Q702708_TriggerIn:OnPostComponentPrepare()
    print("Q702708_TriggerIn - OnPostComponentPrepare")
    this:AddComponentTrigger(60, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7027)
end

function Q702708_TriggerIn:TriggerIn()
    print("Q702708_TriggerIn - TriggerIn")
    actorMgr:GetActor("7027"):ShowBlackScreenWithDialogText(0.5, 3, 0.5, function(arg1)
        actorMgr:GetActor("7027"):PlayerEnterDungeonByData({entrySceneId = 20381, pointId = 2, dungeonId = 1355, questId = 702708, questPointCfgId = 2}, datas.__EmbedClientConfig_47, nil, nil)
    end, nil, nil, 0, true, true)

    this:DestroySelf()
end

function Q702708_TriggerIn:PreTriggerIn()
    print("Q702708_TriggerIn - PreTriggerIn")
end

function Q702708_TriggerIn:LightUpTriggerIn()
    print("Q702708_TriggerIn - LightUpTriggerIn")
end

function Q702708_TriggerIn:TriggerOut()
    print("Q702708_TriggerIn - TriggerOut")
end

return Q702708_TriggerIn
