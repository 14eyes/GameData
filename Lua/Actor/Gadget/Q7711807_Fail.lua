require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711807_Fail = class("Q7711807_Fail", GadgetActorProxy)
Q7711807_Fail.defaultAlias = "Q7711807_Fail"
local Q77118ClientConfig = require("Quest/Client/Q77118ClientConfig")

local this
local subIDs = Q77118ClientConfig.SubIDs
local datas = Q77118ClientConfig.Datas
local npcs = Q77118ClientConfig.Npcs
local points = Q77118ClientConfig.Points

function Q7711807_Fail:ActorDestroy(arg1, arg2)
    if arg2 == nil or arg2 == 0 then
        local actor = actorMgr:GetActor(arg1)
        if actor ~= nil then
            actor:DestroySelf()
            return
        end
    else
        local str = arg1 .. tostring(arg2)
        local actor = actorMgr:GetActor(str)
        if actor ~= nil then
            actor:DestroySelf()
            return
        end
    end
end

function Q7711807_Fail:OnPostDataPrepare()
    print("Q7711807_Fail - OnPostDataPrepare")
    this = self
end

function Q7711807_Fail:OnPostComponentPrepare()
    print("Q7711807_Fail - OnPostComponentPrepare")
    this:AddComponentTrigger(50, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77118)
end

function Q7711807_Fail:TriggerIn()
    print("Q7711807_Fail - TriggerIn")
end

function Q7711807_Fail:PreTriggerIn()
    print("Q7711807_Fail - PreTriggerIn")
end

function Q7711807_Fail:LightUpTriggerIn()
    print("Q7711807_Fail - LightUpTriggerIn")
end

function Q7711807_Fail:TriggerOut()
    print("Q7711807_Fail - TriggerOut")
    actorUtils.FinishQuestID(true, 7711807)
    this:ActorDestroy("Q7711807_Fail", 77118)
end

return Q7711807_Fail
