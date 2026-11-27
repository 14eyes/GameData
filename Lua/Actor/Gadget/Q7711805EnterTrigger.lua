require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711805EnterTrigger = class("Q7711805EnterTrigger", GadgetActorProxy)
Q7711805EnterTrigger.defaultAlias = "Q7711805EnterTrigger"
local Q77118ClientConfig = require("Quest/Client/Q77118ClientConfig")

local this
local subIDs = Q77118ClientConfig.SubIDs
local datas = Q77118ClientConfig.Datas
local npcs = Q77118ClientConfig.Npcs
local points = Q77118ClientConfig.Points

function Q7711805EnterTrigger:OnPostDataPrepare()
    print("Q7711805EnterTrigger - OnPostDataPrepare")
    this = self
end

function Q7711805EnterTrigger:OnPostComponentPrepare()
    print("Q7711805EnterTrigger - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(200, 200, 50, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77118)
end

function Q7711805EnterTrigger:TriggerIn()
    print("Q7711805EnterTrigger - TriggerIn")
    actorMgr:GetActor("77118"):DisableMainPageByQuest(true, "DisablenangangUI")
end

function Q7711805EnterTrigger:PreTriggerIn()
    print("Q7711805EnterTrigger - PreTriggerIn")
end

function Q7711805EnterTrigger:LightUpTriggerIn()
    print("Q7711805EnterTrigger - LightUpTriggerIn")
end

function Q7711805EnterTrigger:TriggerOut()
    print("Q7711805EnterTrigger - TriggerOut")
    actorMgr:GetActor("77118"):DisableMainPageByQuest(false, "DisablenangangUI")
end

return Q7711805EnterTrigger
