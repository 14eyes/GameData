require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest7043 = class("Quest7043", QuestActorProxy)
Quest7043.defaultAlias = "Quest7043"
local clientData
local this
local mainID
local actorAlias

function Quest7043:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest7043:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["704301"] = self.OnSubStart704301,
        ["704302"] = self.OnSubStart704302,
        ["704303"] = self.OnSubStart704303,
        ["704304"] = self.OnSubStart704304,
        ["704305"] = self.OnSubStart704305,
        ["704306"] = self.OnSubStart704306,
        ["704307"] = self.OnSubStart704307,
        ["704308"] = self.OnSubStart704308,
        ["704309"] = self.OnSubStart704309,
        ["704310"] = self.OnSubStart704310,
        ["704311"] = self.OnSubStart704311,
        ["704312"] = self.OnSubStart704312,
        ["704313"] = self.OnSubStart704313,
        ["704314"] = self.OnSubStart704314,
        ["704315"] = self.OnSubStart704315,
        ["704316"] = self.OnSubStart704316,
        ["704317"] = self.OnSubStart704317
    }
end

function Quest7043:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["704301"] = self.OnSubFinish704301,
        ["704302"] = self.OnSubFinish704302,
        ["704303"] = self.OnSubFinish704303,
        ["704304"] = self.OnSubFinish704304,
        ["704305"] = self.OnSubFinish704305,
        ["704306"] = self.OnSubFinish704306,
        ["704307"] = self.OnSubFinish704307,
        ["704308"] = self.OnSubFinish704308,
        ["704309"] = self.OnSubFinish704309,
        ["704310"] = self.OnSubFinish704310,
        ["704311"] = self.OnSubFinish704311,
        ["704312"] = self.OnSubFinish704312,
        ["704313"] = self.OnSubFinish704313,
        ["704314"] = self.OnSubFinish704314,
        ["704315"] = self.OnSubFinish704315,
        ["704316"] = self.OnSubFinish704316,
        ["704317"] = self.OnSubFinish704317
    }
end

function Quest7043:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest7043:OnSubStart704301(arg1)
    print("OnSubStart704301")
end

function Quest7043:OnSubFinish704301(arg1)
    print("OnSubFinish704301")
end

function Quest7043:OnSubStart704302(arg1)
    print("OnSubStart704302")
end

function Quest7043:OnSubFinish704302(arg1)
    print("OnSubFinish704302")
end

function Quest7043:OnSubStart704303(arg1)
    print("OnSubStart704303")
end

function Quest7043:OnSubFinish704303(arg1)
    print("OnSubFinish704303")
end

function Quest7043:OnSubStart704304(arg1)
    print("OnSubStart704304")
end

function Quest7043:OnSubFinish704304(arg1)
    print("OnSubFinish704304")
end

function Quest7043:OnSubStart704305(arg1)
    print("OnSubStart704305")
end

function Quest7043:OnSubFinish704305(arg1)
    print("OnSubFinish704305")
end

function Quest7043:OnSubStart704306(arg1)
    print("OnSubStart704306")
end

function Quest7043:OnSubFinish704306(arg1)
    print("OnSubFinish704306")
end

function Quest7043:OnSubStart704307(arg1)
    print("OnSubStart704307")
end

function Quest7043:OnSubFinish704307(arg1)
    print("OnSubFinish704307")
end

function Quest7043:OnSubStart704308(arg1)
    print("OnSubStart704308")
end

function Quest7043:OnSubFinish704308(arg1)
    print("OnSubFinish704308")
end

function Quest7043:OnSubStart704309(arg1)
    print("OnSubStart704309")
end

function Quest7043:OnSubFinish704309(arg1)
    print("OnSubFinish704309")
end

function Quest7043:OnSubStart704310(arg1)
    print("OnSubStart704310")
end

function Quest7043:OnSubFinish704310(arg1)
    print("OnSubFinish704310")
end

function Quest7043:OnSubStart704311(arg1)
    print("OnSubStart704311")
end

function Quest7043:OnSubFinish704311(arg1)
    print("OnSubFinish704311")
end

function Quest7043:OnSubStart704312(arg1)
    print("OnSubStart704312")
end

function Quest7043:OnSubFinish704312(arg1)
    print("OnSubFinish704312")
end

function Quest7043:OnSubStart704313(arg1)
    print("OnSubStart704313")
end

function Quest7043:OnSubFinish704313(arg1)
    print("OnSubFinish704313")
end

function Quest7043:OnSubStart704314(arg1)
    print("OnSubStart704314")
end

function Quest7043:OnSubFinish704314(arg1)
    print("OnSubFinish704314")
end

function Quest7043:OnSubStart704315(arg1)
    print("OnSubStart704315")
end

function Quest7043:OnSubFinish704315(arg1)
    print("OnSubFinish704315")
end

function Quest7043:OnSubStart704316(arg1)
    print("OnSubStart704316")
end

function Quest7043:OnSubFinish704316(arg1)
    print("OnSubFinish704316")
end

function Quest7043:OnSubStart704317(arg1)
    print("OnSubStart704317")
end

function Quest7043:OnSubFinish704317(arg1)
    print("OnSubFinish704317")
end

return Quest7043
