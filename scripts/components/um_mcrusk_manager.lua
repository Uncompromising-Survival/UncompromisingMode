return Class(function(self, inst)
    self.inst = inst
    assert(TheWorld.ismastersim, "um_mcrusk_manager should not exist on client")
    --AXE This is essentially a big ol bat in the cave, pooping everywhere...

	self.mcrusk_camps = {} -- AXE All Mcrusk camps are controlled by the scale that is positioned in the middle of them.
	-- This component doesn't have to search for all the camps, instead. The camps insert themselves into this first.
	
	local function PlaceAllSigns(self)
		if self.mcrusk_camps and #self.mcrusk_camps > 0 then
			for i,camp in ipairs(self.mcrusk_camps) do
				camp:PlaceSigns()
			end
		end
		self.signs_placed = true
	end

	function self:ShowCamps()
		for i,camp in ipairs(self.mcrusk_camps) do
			camp:DetermineStatus()
		end
		print("debug-McRusk showing")
	end

	function self:PickNewCamp()
		local migrate_camps = {}
		for i,camp in ipairs(self.mcrusk_camps) do
			if not camp.prev_show then
				table.insert(migrate_camps,camp)				
			end
		end
		local chosen = math.random(1,#migrate_camps)
		print("debug-Mcrusk picked "..chosen)
		self.mcrusk_is_mad = nil
		migrate_camps[chosen].should_show = true
	end

	function self:CampSanityCheck() -- AXE Check incase the initialization was bunked.
		print("debug-Mcrusk running a sanity check")
		local chosen_camp = false
		for i,camp in ipairs(self.mcrusk_camps) do
			if camp.should_show then
				chosen_camp = true			
			end
		end
		return chosen_camp
	end

	function self:FindCampAndHide()
		for i,camp in ipairs(self.mcrusk_camps) do
			if camp.prev_show then
				camp.prev_show = nil
			end
			if camp.should_show then
				camp.should_show = nil	
				camp.prev_show = true		
			end
		end
	end

	function self:OnPostInit()
		print("debug-McRusk running pre postinit")
		self.inst:DoTaskInTime(0,function(inst)
			if not self.um_rusk_camp_init or self:CampSanityCheck() then
				self.um_rusk_camp_init = true
				print("debug-McRusk running postinit")
				self:PickNewCamp()
			end
			self:ShowCamps()
		end)
		if not self.signs_placed then
			PlaceAllSigns(self)
		end
    end

	function self:OnSave()
		local data = {}
		if self.um_rusk_camp_init then
			data.um_rusk_camp_init = true
		end
		if self.signs_placed then
			data.signs_placed = true
		end
		if self.mcrusk_is_mad then
			data.mcrusk_is_mad = true
		end
		return data
	end

	function self:OnLoad(data,...)
		if data.um_rusk_camp_init then
			self.um_rusk_camp_init = true
		end
		if data.signs_placed then
			self.signs_placed = true
		end
		if data.mcrusk_is_mad then
			self.mcrusk_is_mad = true
		end
	end

    self.OnSeasonChange = function(inst, season)
		self:FindCampAndHide()
		self:PickNewCamp() 
		self:ShowCamps()
    end

    inst:WatchWorldState("season",self.OnSeasonChange)

end)
