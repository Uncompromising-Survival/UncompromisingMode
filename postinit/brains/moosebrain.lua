local env = env
GLOBAL.setfenv(1, GLOBAL)
-----------------------------------------------------------------
local function FindNode(self, fn)
    for id, node in pairs(self) do
        if fn(node) then
            return node
        end
    end
end

local function IsGoAwayNode(node)
    return node.name == "Go Away"
end

local function FindGoAwayNode(node)
    return node.name == "Parallel" and FindNode(node.children, IsGoAwayNode)
end

local function WhyAreYouRunning(self)
    local ParallelNode = FindNode(self.bt.root.children, FindGoAwayNode)
    local GoAwayNode = ParallelNode and FindNode(ParallelNode.children, IsGoAwayNode)
    local _GoAwayNode_fn = GoAwayNode and GoAwayNode.fn
    if _GoAwayNode_fn then
        GoAwayNode.fn = function(...)
            if self.inst:UMShouldNotDespawn() then return false end
            return _GoAwayNode_fn(...)
        end
    end
    if self.bt.root.children then
        for i = #self.bt.root.children, 1, -1 do
            if self.bt.root.children[i].name == "ChaseAndAttack" then
                for j = 0, 2 do
                    table.insert(self.bt.root.children, i - 2 + j, table.remove(self.bt.root.children, i + j))
                end
                break
            end
        end
    end
    self.bt.root = PriorityNode({WhileNode(function() return not self.inst.sg:HasStateTag("superhop") end, "<busy state guard>", self.bt.root)}, 0)
end

env.AddBrainPostInit("moosebrain", WhyAreYouRunning)