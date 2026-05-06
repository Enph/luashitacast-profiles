local profile = {};
gcinclude = gFunc.LoadFile('common\\gcinclude.lua');

local sets = {
    Idle = {
        Ammo = { Name = 'Coiste Bodhar', AugPath='A' },
        Head = 'Valorous Mask',
        -- Neck = 'Bathy Choker +1',
        Neck = 'Sanctity Necklace',
        Ear1 = 'Telos Earring',
        -- Ear2 = 'Cessance Earring',
        Body = 'Hjarrandi Breast.',
        -- Hands = 'Volte Moufles',
        Ring1 = 'Murky Ring',
        Ring2 = 'Chirich Ring +1',
        Back = { Name = 'Cichol\'s Mantle', Augment = { [1] = 'DEX+20', [2] = 'Accuracy+30', [3] = 'Attack+20', [4] = '"Dbl.Atk."+10', [5] = 'Damage taken-5%' } },
        Waist = { Name = 'Sailfi Belt +1', AugPath='A' },
        Legs = 'Volte Brayettes',
        Feet = 'Nyame Sollerets',
    },
    Resting = {},
    Idle_Regen = {
        -- Head = 'Crepuscular Helm',
        -- Neck = 'Bathy Choker +1',
        Ear1 = 'Infused Earring',
        Body = 'Sacro Breastplate',
        -- Hands = 'Volte Moufles',
        Legs = 'Volte Brayettes',
        Ring1 = 'Chirich Ring +1',
        Ring2 = 'Murky Ring',
    },
    Idle_Refresh = {
        Ring1 = 'Stikini Ring +1',
        Ring2 = 'Stikini Ring +1',
    },
    Town = {
        -- Main = 'Chango',
        -- Sub = 'Utu Grip',
        Main = 'Naegling',
        Sub = 'Blurred Shield +1',
        Ammo = { Name = 'Coiste Bodhar', AugPath='A' },
        Head = 'Hjarrandi Helm',
        -- Neck = 'Bathy Choker +1',
        Ear1 = 'Infused Earring',
        Ear2 = 'Boii Earring +1', --8
        Body = 'Hjarrandi Breast.',
        Hands = 'Sakpata\'s Gauntlets',
        Ring1 = 'Shneddick Ring',
        Ring2 = 'Chirich Ring +1',
        Back = { Name = 'Cichol\'s Mantle', Augment = { [1] = 'DEX+20', [2] = 'Accuracy+30', [3] = 'Attack+20', [4] = '"Dbl.Atk."+10', [5] = 'Damage taken-5%' } },
        Waist = { Name = 'Sailfi Belt +1', AugPath='A' },
        Legs = 'Volte Brayettes',
        Feet = 'Pumm. Calligae +4',
    },

    Dt = {
        Ammo = 'Staunch Tathlum',
        Head = 'Sakpata\'s Helm',
        Neck = { Name = 'Loricate Torque +1', AugPath='A' },
        Ear1 = { Name = 'Odnowa Earring +1', AugPath='A' },
        -- Ear2 = 'Etiolation Earring',
        Body = 'Sakpata\'s Plate',
        -- Hands = 'Volte Moufles',
        Ring1 = 'Murky Ring',
        Ring2 = { Name = 'Gelatinous Ring +1', AugPath='A' },
        Back = { Name = 'Cichol\'s Mantle', Augment = { [1] = 'DEX+20', [2] = 'Accuracy+30', [3] = 'Attack+20', [4] = '"Dbl.Atk."+10', [5] = 'Damage taken-5%' } },
        Waist = 'Flume Belt',
        Legs = 'Sakpata\'s Cuisses',
        Feet = 'Sakpata\'s Cuisses',
    },

    Tp_Default = { -- 52DA
        Ammo = 'Coiste Bodhar', --3DA
        Head = 'Hjarrandi Helm',
        Neck = 'War. Beads +1', --6
        Ear1 = 'Dedition Earring',
        Ear2 = 'Boii Earring +1', --8
        Body = 'Boii Lorica +3',
        Hands = 'Sakpata\'s Gauntlets',
        Ring1 = 'Niqmaddu Ring',
        Ring2 = 'Petrov Ring',
        Back = { Name = 'Cichol\'s Mantle', Augment = { [1] = 'DEX+20', [2] = 'Accuracy+30', [3] = 'Attack+20', [4] = '"Dbl.Atk."+10', [5] = 'Damage taken-5%' } }, --10
        Waist = { Name = 'Sailfi Belt +1', AugPath='A' },
        Legs = 'Pumm. Cuisses +4',
        Feet = 'Pumm. Calligae +4',
    },
    Tp_Hybrid = {
        Ammo = 'Coiste Bodhar', --3DA
        Head = 'Hjarrandi Helm',
        Neck = 'War. Beads +1', --6
        Ear1 = 'Dedition Earring',
        Ear2 = 'Boii Earring +1', --8
        Body = 'Boii Lorica +3',
        Hands = 'Sakpata\'s Gauntlets',
        Ring1 = 'Niqmaddu Ring',
        Ring2 = 'Petrov Ring',
        Back = { Name = 'Cichol\'s Mantle', Augment = { [1] = 'DEX+20', [2] = 'Accuracy+30', [3] = 'Attack+20', [4] = '"Dbl.Atk."+10', [5] = 'Damage taken-5%' } }, --10
        Waist = { Name = 'Sailfi Belt +1', AugPath='A' },
        Legs = 'Pumm. Cuisses +4',
        Feet = 'Pumm. Calligae +4',
    },
    Tp_Acc = {
        Ammo = 'Coiste Bodhar', --3DA
        Head = 'Hjarrandi Helm',
        Neck = 'War. Beads +1', --6
        Ear1 = 'Dedition Earring',
        Ear2 = 'Boii Earring +1', --8
        Body = 'Boii Lorica +3',
        Hands = 'Sakpata\'s Gauntlets',
        Ring1 = 'Niqmaddu Ring',
        Ring2 = 'Petrov Ring',
        Back = { Name = 'Cichol\'s Mantle', Augment = { [1] = 'DEX+20', [2] = 'Accuracy+30', [3] = 'Attack+20', [4] = '"Dbl.Atk."+10', [5] = 'Damage taken-5%' } }, --10
        Waist = { Name = 'Sailfi Belt +1', AugPath='A' },
        Legs = 'Pumm. Cuisses +4',
        Feet = 'Pumm. Calligae +4',
    },

    Precast = {
        Neck = 'Baetyl Pendant',
        -- Ear2 = 'Etiolation Earring',
        -- Ring1 = 'Prolix Ring',
        -- Feet = 'Odyssean Greaves',
    },

    Preshot = {
    },
    Midshot = {
        Ear1 = 'Telos Earring',
        Ear2 = 'Crep. Earring',
    },

    Weap_Default = {},

    Weap_Naegling = {
        Main = 'Naegling',
        Sub = 'Blurred Shield +1',
    },

    Weap_Chango = {
        Main = 'Chango',
        Sub = 'Utu Grip',
    },

    Ws_Default = {
        Ammo = 'Knobkierrie',
        Head = 'Agoge Mask +3',
        Neck = 'War. Beads +1',
        Ear1 = 'Thrud Earring',
        Ear2 = 'Moonshade Earring',
        Body = 'Pumm. Lorica +4',
        Hands = 'Boii mufflers +3',
        Ring1 = 'Cornelia\'s Ring',
        -- Ring2 = { Name = 'Metamor. Ring +1', AugPath='A' },
        Ring2 = 'Epaminondas\'s Ring',
        Back = { Name = 'Cichol\'s Mantle', Augment = { [1] = 'STR+20', [2] = 'Accuracy+20', [3] = 'Attack+20', [4] = 'Weapon skill damage +10%', [5] = 'Damage taken-5%' } },
        Waist = { Name = 'Sailfi Belt +1', AugPath='A' },
        Legs = 'Boii Cuisses +3',
        Feet = 'Sulev. Leggings +2',
    },
    Ws_Hybrid = {
        Ammo = 'Knobkierrie',
        Head = 'Boii Mask +3',
        Neck = 'War. Beads +1',
        Ear1 = 'Thrud Earring',
        Ear2 = 'Moonshade Earring',
        Body = 'Boii Lorica +3',
        Hands = 'Boii mufflers +3',
        Ring1 = 'Murky Ring',
        Ring2 = 'Cornelia\'s Ring',
        Back = { Name = 'Cichol\'s Mantle', Augment = { [1] = 'STR+20', [2] = 'Accuracy+20', [3] = 'Attack+20', [4] = 'Weapon skill damage +10%', [5] = 'Damage taken-5%' } },
        Waist = { Name = 'Sailfi Belt +1', AugPath='A' },
        Legs = 'Sakpata\'s Cuisses',
        Feet = 'Boii Calligae +2',
    },
    Ws_Acc = {
    },
    Aedge_Default = {
        Ammo = 'Knobkierrie',
        -- Head = { Name = 'Valorous Mask', Augment = { [1] = 'Attack+16', [2] = 'Weapon skill damage +10%', [3] = 'Accuracy+16', [4] = 'Pet: Mag. Acc.+1', [5] = 'Pet: STR+4' } },
        Head = 'Nyame Helm',
        Neck = 'Baetyl Pendant',
        -- Ear1 = 'Friomisi Earring',
        -- Ear2 = 'Crematio Earring',
        Body = 'Nyame Mail',
        Hands = 'Nyame Gauntlets',
        -- Ring1 = 'Shiva Ring +1',
        -- Ring2 = 'Karieyh Ring +1',
        Back = { Name = 'Cichol\'s Mantle', Augment = { [1] = 'STR+20', [2] = 'Accuracy+20', [3] = 'Attack+20', [4] = 'Weapon skill damage +10%', [5] = 'Damage taken-5%' } },
        Waist = 'Eschan Stone',
        Legs = 'Nyame Flanchard',
        Feet = 'Nyame Sollerets',
    },
    Aedge_Hybrid = {
    },
    Aedge_Acc = {
    },
    Savage_Default = { --PDT:-44,  MDT:-50
        Main = 'Naegling',
        Sub = 'Blurred Shield +1',
        Ammo = 'Knobkierrie',
        Head = 'Agoge Mask +3',
        Neck = 'War. Beads +1',
        Ear1 = 'Thrud Earring',
        Ear2 = 'Moonshade Earring',
        Body = 'Sakpata\'s Plate',
        Hands = 'Boii mufflers +3',
        Ring1 = 'Sroda Ring',
        Ring2 = 'Cornelia\'s Ring',
        Back = { Name = 'Cichol\'s Mantle', Augment = { [1] = 'STR+20', [2] = 'Accuracy+20', [3] = 'Attack+20', [4] = 'Weapon skill damage +10%', [5] = 'Damage taken-5%' } },
        Waist = { Name = 'Sailfi Belt +1', AugPath='A' },
        Legs = 'Boii Cuisses +3',
        Feet = 'Sulev. Leggings +2',
    },
    Savage_Hybrid = { --PDT:-50,  MDT:-50
        Main = 'Naegling',
        Sub = 'Blurred Shield +1',
        Ammo = 'Knobkierrie',
        Head = 'Agoge Mask +4',
        Neck = { Name = 'Loricate Torque +1', AugPath='A' },
        Ear1 = 'Thrud Earring',
        Ear2 = 'Moonshade Earring',
        Body = 'Sakpata\'s Plate',
        Hands = 'Sakpata\'s Gauntlets',
        Ring1 = 'Murky Ring',
        Ring2 = 'Cornelia\'s Ring',
        Back = { Name = 'Cichol\'s Mantle', Augment = { [1] = 'STR+20', [2] = 'Accuracy+20', [3] = 'Attack+20', [4] = 'Weapon skill damage +10%', [5] = 'Damage taken-5%' } },
        Waist = { Name = 'Sailfi Belt +1', AugPath='A' },
        Legs = 'Boii Cuisses +3',
        Feet = 'Sakpata\'s Cuisses',
    },
    Savage_Acc = {
        Main = 'Naegling',
        Sub = 'Blurred Shield',
        Ammo = 'Knobkierrie',
        Head = 'Agoge Mask +3',
        Neck = 'War. Beads +1',
        Ear1 = 'Schere Earring',
        Ear2 = 'Moonshade Earring',
        Body = 'Pumm. Lorica +4',
        Hands = 'Boii mufflers +3',
        Ring1 = 'Regal Ring',
        Ring2 = 'Cornelia\'s Ring',
        Back = { Name = 'Cichol\'s Mantle', Augment = { [1] = 'STR+20', [2] = 'Accuracy+20', [3] = 'Attack+20', [4] = 'Weapon skill damage +10%', [5] = 'Damage taken-5%' } },
        Waist = { Name = 'Sailfi Belt +1', AugPath='A' },
        Legs = 'Boii Cuisses +3',
        Feet = 'Sulev. Leggings +2',
    },
    Impulse_Default = {
        -- Head = { Name = 'Valorous Mask', Augment = { [1] = 'Attack+16', [2] = 'Weapon skill damage +10%', [3] = 'Accuracy+16', [4] = 'Pet: Mag. Acc.+1', [5] = 'Pet: STR+4' } },
        Neck = 'Fotia Gorget',
        Ear1 = 'Thrud Earring',
        Ear2 = 'Schere Earring',
        Body = 'Nyame Mail',--AF+3
        Hands = 'Boii mufflers +3',
        -- Ring1 = 'Beithir Ring',
        -- Ring2 = 'Karieyh Ring +1',
        Back = { Name = 'Cichol\'s Mantle', Augment = { [1] = 'STR+20', [2] = 'Accuracy+20', [3] = 'Attack+20', [4] = 'Weapon skill damage +10%', [5] = 'Damage taken-5%' } },
        Waist = 'Fotia Belt',
        Legs = 'Sakpata\'s Cuisses',--Valorous
        Feet = 'Sulev. Leggings +2',
    },
    Impulse_Hybrid = {
    },
    Impulse_Acc = {
    },
    Upheaval_Default = { -- PDT:-37,  MDT:-50
        Main = 'Chango',
        Sub = 'Utu Grip',
        Ammo = 'Crepuscular Pebble',
        Head = 'Agoge Mask +3',
        Neck = 'War. Beads +1',
        Ear1 = 'Thrud Earring',
        Ear2 = 'Moonshade Earring',
        Body = 'Sakpata\'s Plate',
        Hands = 'Sakpata\'s Gauntlets',
        Ring1 = 'Niqmaddu Ring',
        Ring2 = 'Cornelia\'s Ring',
        Back = { Name = 'Cichol\'s Mantle', Augment = { [1] = 'Damage taken-5%', [2] = 'Accuracy+20', [3] = 'Attack+20', [4] = 'VIT+30', [5] = 'Weapon skill damage +10%' } },
        Waist = { Name = 'Sailfi Belt +1', AugPath='A' },
        Legs = 'Boii Cuisses +3',
        Feet = 'Sakpata\'s Cuisses',
    },
    Upheaval_Hybrid = { -- PDT:-50,  MDT:-50
        Main = 'Chango',
        Sub = 'Utu Grip',
        Ammo = 'Crepuscular Pebble',
        Head = 'Agoge Mask +3',
        Neck = 'War. Beads +1',
        Ear1 = 'Thrud Earring',
        Ear2 = 'Moonshade Earring',
        Body = 'Sakpata\'s Plate',
        Hands = 'Sakpata\'s Gauntlets',
        Ring1 = 'Gelatinous Ring +1',
        Ring2 = 'Cornelia\'s Ring',
        Back = { Name = 'Cichol\'s Mantle', Augment = { [1] = 'Damage taken-5%', [2] = 'Accuracy+20', [3] = 'Attack+20', [4] = 'VIT+30', [5] = 'Weapon skill damage +10%' } },
        Waist = { Name = 'Sailfi Belt +1', AugPath='A' },
        Legs = 'Boii Cuisses +3',
        Feet = 'Sakpata\'s Cuisses',
    },


    Aspis ={
        Sub = 'Diamond Aspis',
    },
    Tomahawk = {
        Ammo = 'Thr. Tomahawk',
	},
    Warcry = {
        Head = 'Agoge Mask +3',
	},
    Aggressor = {
        Head = 'Pumm. Mask +4',
        Body = 'Agoge Lorica +3',
	},
    MightyStrikes = {
        Hands = 'Agoge Mufflers +3',
	},
    Berserk = {
        Body = 'Pumm. Lorica +4',
        Feet = 'Agoge Calligae +3',
	},
    BloodRage = {
        Body = 'Boii Lorica +3',
	},
    WarriorsCharge = {
        Legs = 'Agoge Cuisses +3',
    },
    TH = {
        Ammo = 'Per. Lucky Egg',
        Head = 'Wh. Rarab Cap +1',
        Hands = { Name = 'Valorous Mitts', Augment = { [1] = '"Mag. Atk. Bns."+7', [2] = 'Mag. Acc.+7', [3] = '"Treasure Hunter"+1', [4] = 'STR+10', [5] = 'Accuracy+14', [6] = 'Attack+14', [7] = 'Rng.Atk.+17' } },
		Waist = 'Chaac Belt',
	},
    Movement = {
        -- Feet = 'Hermes\' Sandals',
        Ring1 = 'Shneddick Ring',
	},
    ['test'] = {
        Main = 'Naegling',
        Ammo = { Name = 'Coiste Bodhar', AugPath='A' },
        Neck = 'Sanctity Necklace',
        Ear1 = 'Infused Earring',
        Body = 'Hjarrandi Breast.',
        Hands = { Name = 'Valorous Mitts', Augment = { [1] = '"Mag. Atk. Bns."+7', [2] = 'Mag. Acc.+7', [3] = '"Treasure Hunter"+1', [4] = 'STR+10', [5] = 'Accuracy+14', [6] = 'Attack+14', [7] = 'Rng.Atk.+17' } },
        Ring1 = 'Shneddick Ring',
        Ring2 = 'Chirich Ring +1',
        Back = { Name = 'Cichol\'s Mantle', Augment = { [1] = 'Damage taken-5%', [2] = '"Dbl.Atk."+10', [3] = 'Accuracy+30', [4] = 'Attack+20', [5] = 'DEX+20' } },
        Waist = { Name = 'Sailfi Belt +1', AugPath='A' },
        Feet = 'Pumm. Calligae +4',
    },
};
profile.Sets = sets;

profile.Packer = {
    {Name = 'Thr. Tomahawk', Quantity = 'all'},
    -- {Name = 'Red Curry Bun', Quantity = 'all'},
};

profile.OnLoad = function()
	gSettings.AllowAddSet = true;
    gcinclude.Initialize();

    AshitaCore:GetChatManager():QueueCommand(1, '/macro book 3');
    AshitaCore:GetChatManager():QueueCommand(1, '/macro set 10');
    (function() AshitaCore:GetChatManager():QueueCommand(-1, '/lockstyleset 5') end):once(5);

    gcinclude.settings.RegenGearHPP = 65;
    -- gcinclude.settings.RefreshGearMPP = 40;
end

profile.OnUnload = function()
    gcinclude.Unload();
end

profile.HandleCommand = function(args)
    gcinclude.HandleCommands(args);
end

profile.HandleDefault = function()
    gFunc.EquipSet(sets.Idle);

	local player = gData.GetPlayer();
    if (player.Status == 'Engaged') then
        gFunc.EquipSet(sets.Tp_Default)
        if (gcdisplay.GetCycle('Weapon') ~= 'Default') then
            gFunc.EquipSet('Weap_'..gcdisplay.GetCycle('Weapon'));
        end
        if (gcdisplay.GetCycle('MeleeSet') ~= 'Default') then
			gFunc.EquipSet('Tp_' .. gcdisplay.GetCycle('MeleeSet'))
        end
		if (gcdisplay.GetToggle('TH') == true) then gFunc.EquipSet(sets.TH) end
    elseif (player.Status == 'Resting') then
        gFunc.EquipSet(sets.Resting);
    elseif (player.IsMoving == true) then
		gFunc.EquipSet(sets.Movement);
    end

    gcinclude.CheckDefault ();
    if (gcdisplay.GetToggle('DTset') == true) then gFunc.EquipSet(sets.Dt) end;
    if (gcdisplay.GetToggle('Kite') == true) then gFunc.EquipSet(sets.Movement) end;
end

profile.HandleAbility = function()
    local ability = gData.GetAction();

    if ability.Name == 'Tomahawk' then gFunc.EquipSet(sets.Tomahawk);
    elseif ability.Name == 'Berserk' then gFunc.EquipSet(sets.Berserk);
    elseif ability.Name == 'Aggressor' then gFunc.EquipSet(sets.Aggressor);
    elseif ability.Name == 'Warcry' then gFunc.EquipSet(sets.Warcry);
    -- elseif ability.Name == 'Defender' then gFunc.EquipSet(sets.Defender);
    elseif ability.Name == 'Blood Rage' then gFunc.EquipSet(sets.BloodRage);
    elseif ability.Name == 'Warrior\'s Charge' then gFunc.EquipSet(sets.WarriorsCharge);
    end;

    gcinclude.CheckCancels();
end

profile.HandleItem = function()
    local item = gData.GetAction();

	if string.match(item.Name, 'Holy Water') then gFunc.EquipSet(gcinclude.sets.Holy_Water) end
end

profile.HandlePrecast = function()
    local spell = gData.GetAction();
    gFunc.EquipSet(sets.Precast);

    gcinclude.CheckCancels();
end

profile.HandleMidcast = function()
	if (gcdisplay.GetToggle('TH') == true) then gFunc.EquipSet(sets.TH) end
end

profile.HandlePreshot = function()
    gFunc.EquipSet(sets.Preshot);
end

profile.HandleMidshot = function()
    gFunc.EquipSet(sets.Midshot);
	if (gcdisplay.GetToggle('TH') == true) then gFunc.EquipSet(sets.TH) end
end

profile.HandleWeaponskill = function()
    local canWS = gcinclude.CheckWsBailout();
    if (canWS == false) then gFunc.CancelAction() return;
    else
        local ws = gData.GetAction();

        gFunc.EquipSet(sets.Ws_Default)
        -- if (gcdisplay.GetCycle('MeleeSet') ~= 'Default') then
        --     gFunc.EquipSet('Ws_' .. gcdisplay.GetCycle('MeleeSet')) end

        if string.match(ws.Name, 'Aeolian Edge') then
            gFunc.EquipSet(sets.Aedge_Default)
            if (gcdisplay.GetCycle('MeleeSet') ~= 'Default') then
                gFunc.EquipSet('Aedge_' .. gcdisplay.GetCycle('MeleeSet')); end
            if (gcdisplay.GetCycle('MeleeSet') == 'Default') then gcinclude.DoMoonshade() end;
        elseif string.match(ws.Name, 'Savage Blade') then
            gFunc.EquipSet(sets.Savage_Default)
            if (gcdisplay.GetCycle('MeleeSet') ~= 'Default') then
                gFunc.EquipSet('Savage_' .. gcdisplay.GetCycle('MeleeSet')); end
            if (gcdisplay.GetCycle('MeleeSet') == 'Default') then gcinclude.DoMoonshade() end;
        elseif string.match(ws.Name, 'Impulse Drive') then
            gFunc.EquipSet(sets.Impulse_Default)
            if (gcdisplay.GetCycle('MeleeSet') ~= 'Default') then
                gFunc.EquipSet('Impulse_' .. gcdisplay.GetCycle('MeleeSet')); end
            if (gcdisplay.GetCycle('MeleeSet') == 'Default') then gcinclude.DoMoonshade() end;
        elseif string.match(ws.Name, 'Upheaval') then
                gFunc.EquipSet(sets.Upheaval_Default)
            if (gcdisplay.GetCycle('MeleeSet') ~= 'Default') then
                gFunc.EquipSet('Upheaval_' .. gcdisplay.GetCycle('MeleeSet')); end
            if (gcdisplay.GetCycle('MeleeSet') == 'Default') then gcinclude.DoMoonshade() end;
        elseif string.match(ws.Name, 'Destroyer') then
            gFunc.EquipSet(sets.Destroyer_Default)
        end
    end
end

return profile;
