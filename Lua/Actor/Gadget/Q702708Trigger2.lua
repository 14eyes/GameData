require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702708Trigger2 = class("Q702708Trigger2", GadgetActorProxy)
Q702708Trigger2.defaultAlias = "Q702708Trigger2"
local Q7027ClientConfig = require("Quest/Client/Q7027ClientConfig")

local this
local subIDs = Q7027ClientConfig.SubIDs
local datas = Q7027ClientConfig.Datas
local npcs = Q7027ClientConfig.Npcs
local points = Q7027ClientConfig.Points

function Q702708Trigger2:OnPostDataPrepare()
    print("Q702708Trigger2 - OnPostDataPrepare")
    this = self
end

function Q702708Trigger2:OnPostComponentPrepare()
    print("Q702708Trigger2 - OnPostComponentPrepare")
    this:AddComponentTrigger(5, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7027)
end

function Q702708Trigger2:TriggerIn()
    print("Q702708Trigger2 - TriggerIn")
    actorMgr:GetActor("7027"):ShowBlackScreenWithDialogText(0.5, 3, 0.5, function(arg1)
        actorMgr:GetActor("7027"):PlayerEnterDungeonByData({entrySceneId = 20374, pointId = 20374007, dungeonId = 1355, questId = 702708, questPointCfgId = 3}, datas.__EmbedClientConfig_52, nil, nil)
    end, nil, nil, 0, true, true)
end

function Q702708Trigger2:PreTriggerIn()
    print("Q702708Trigger2 - PreTriggerIn")
end

function Q702708Trigger2:LightUpTriggerIn()
    print("Q702708Trigger2 - LightUpTriggerIn")
end

function Q702708Trigger2:TriggerOut()
    print("Q702708Trigger2 - TriggerOut")
end

return Q702708Trigger2
