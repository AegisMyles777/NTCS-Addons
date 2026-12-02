
NTRSONAR.UpdateLimbAfflictions = {

	--Nerve Damage
	nervedamage = {
		update = function(c, limbaff, i, type)
			if limbaff[i].strength > 0 then
			end
		end,
	},

	--Muscle Damage
	muscledamage = {
		update = function(c, limbaff, i, type)
			if limbaff[i].strength > 0 then
			end
		end,
	}

}

NTRSONAR.UpdateAfflictions = {

	-- Acoustic Trauma
	acoustictrauma = {
		max = 100,
		update = function(c, i)
			if c.afflictions[i].strength > 0 then
			end
		end,
	},

	-- Vibration Damage
	vibrationdamage = {
		max = 100,
		update = function(c, i)
			if c.afflictions[i].strength > 0 then
			end
		end,
	},

	-- Ruptured Lung
	rupturedlung = {
		max = 100,
		update = function(c, i)
			if c.afflictions[i].strength > 0 then
				if c.afflictions[i].strength > 25 then
					NTC.SetSymptomTrue(c.character, "triggersym_respiratoryarrest", 2)
				end
			end
		end,
	},

	-- Brain Hemmorrgagagdseegeg
	brainhemorrhage = {
		max = 100,
		update = function(c, i)
			if c.afflictions[i].strength > 0 then
				c.afflictions.cerebralhypoxia.strength = c.afflictions.cerebralhypoxia.strength + (c.afflictions[i].strength/5) * NT.Deltatime
			end
		end,
	},

	-- Photopsia
	photopsia = {
		max = 100,
		update = function(c, i)
			if c.afflictions[i].strength > 0 then
			end
		end,
	},

	-- Aphasia
	aphasia = {
		max = 100,
		update = function(c, i)
			if c.afflictions[i].strength > 0 then
			end
		end,
	},

	-- Ataxia 
	ataxia  = {
		max = 100,
		update = function(c, i)
			if c.afflictions[i].strength > 0 then
			end
		end,
	},

	-- Manna Overdose
	mannaoverdose  = {
		max = 100,
		update = function(c, i)
			if c.afflictions[i].strength > 0 then
			end
		end,
	}
}	

-- Afflictions used for blood related stuff.
NTRSONAR.UpdateBloodAfflictions = {

	-- Manna Influence
	mannainfluence = {
		update = function (c, i)
			if c.afflictions[i].strength > 0 then
			end
		end
	}
}

-- Add to Neuro Limb Afflictions.
for k, v in pairs(NTRSONAR.UpdateLimbAfflictions) do
	NT.LimbAfflictions[k] = v
end

-- Add to Neuro Afflictions.
for k, v in pairs(NTRSONAR.UpdateAfflictions) do
	NT.Afflictions[k] = v
end

-- Add to neuro afflictions
for k, v in pairs(NTRSONAR.UpdateBloodAfflictions) do 
	NT.Afflictions[k] = v
end