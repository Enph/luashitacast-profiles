local profile = {};
gcinclude = gFunc.LoadFile('common\\gcinclude.lua');

local sets = {
    Idle = {
        Main = 'Bolelabunga',
        -- Sub = 'Genmei Shield',
        Ammo = 'Staunch Tathlum',
        Head = 'Agwu\'s Cap',
        Neck = 'Loricate Torque +1',
        Ear1 = 'Eabani Earring',
        -- Ear2 = 'Etiolation Earring',
        Body = 'Agwu\'s Robe',
        -- Hands = 'Amalric Gages +1',
        Ring1 = 'Stikini Ring +1',
        Ring2 = { Name = 'Metamor. Ring +1', AugPath='A' },
        -- Back = { Name = 'Taranus\'s Cape', Augment = { [1] = 'Damage taken-5%', [2] = '"Mag. Atk. Bns."+10', [3] = 'Mag. Acc+20', [4] = 'INT+20', [5] = 'Magic Damage +20' } },
        Waist = 'Gishdubar Sash',
        Legs = 'Agwu\'s Slops',
        Feet = 'Volte Gaiters',
    },
    Idle_Staff = {
        Main = 'Marin Staff +1',
        Sub = 'Enki Strap',
    },
    Resting = {},
    Idle_Regen = {
        -- Neck = 'Bathy Choker +1',
        Ear1 = 'Infused Earring',
        Ring2 = 'Chirich Ring +1',
    },
    Idle_Refresh = {
        -- Head = 'Befouled Crown',
        Neck = 'Sibyl Scarf',
        Waist = 'Fucho-no-Obi',
        Ring1 = 'Stikini Ring +1',
        Ring2 = 'Stikini Ring +1',
        -- Legs = 'Assid. Pants +1',
        Back = { Name = 'Taranus\'s Cape', Augment = { [1] = '"Fast Cast"+10', [2] = 'Magic Damage+20', [3] = 'MP+80', [4] = 'Mag. Acc.+20' } },
    },
    Town = {
        Main = 'Bunzi\'s Rod',
        Sub = 'Culminus',
        Ammo = 'Pemphredo Tathlum',
        Head = 'Agwu\'s Cap',
        -- Neck = 'Bathy Choker +1',
        Body = 'Agwu\'s Robe',
        -- Hands = 'Amalric Gages +1',
        -- Back = { Name = 'Taranus\'s Cape', Augment = { [1] = 'Damage taken-5%', [2] = '"Mag. Atk. Bns."+10', [3] = 'Mag. Acc+20', [4] = 'INT+20', [5] = 'Magic Damage +20' } },
        Legs = 'Agwu\'s Slops',
        -- Feet = 'Herald\'s Gaiters',
    },

    Dt = {
        Ammo = 'Staunch Tathlum',
        Head = 'Nyame Helm',
        Neck = 'Loricate Torque +1',
        Ear1 = 'Odnowa Earring +1',
        -- Ear2 = 'Etiolation Earring',
        Body = 'Agwu\'s Robe',
        Hands = 'Nyame Gauntlets',
        Ring1 = 'Murky Ring',
        Ring2 = 'Gelatinous Ring +1',
        -- Back = { Name = 'Taranus\'s Cape', Augment = { [1] = 'Damage taken-5%', [2] = '"Mag. Atk. Bns."+10', [3] = 'Mag. Acc+20', [4] = 'INT+20', [5] = 'Magic Damage +20' } },
        Waist = 'Gishdubar Sash',
        Legs = 'Nyame Flanchard',
        Feet = 'Nyame Sollerets',
    },

    Tp_Default = {
        Head = 'Nyame Helm',
        Ear1 = 'Telos Earring',
        Ear2 = 'Crep. Earring',
        Body = 'Nyame Mail',
        Hands = 'Nyame Gauntlets',
        Ring1 = 'Chirich Ring +1',
        Ring2 = 'Chirich Ring',
        Legs = 'Nyame Flanchard',
        Feet = 'Nyame Sollerets',
    },
    Tp_Hybrid = {
    },
    Tp_Acc = {
        -- Ring1 = 'Cacoethic Ring +1',
        Ring2 = 'Chirich Ring +1',
    },


    Precast = { -- 66 without Oseem
        Ammo = 'Impatiens', -- QM 2
        Head = 'Merlinic Hood', -- 8, Oseem Aug - FC 6%+
        Neck = 'Baetyl Pendant', -- 4
        Ear1 = 'Malignance Earring', -- 4
        Ear2 = 'Loquac. Earring', -- 2
        Body = 'Zendik Robe', -- 13
        -- Hands = 'Merlinic Dastanas', -- Oseem Aug - FC 6%+
        Ring1 = 'Kishar Ring', -- 4
        Ring2 = 'Lebeche Ring',-- QM 2
        Back = { Name = 'Taranus\'s Cape', Augment = { [1] = '"Fast Cast"+10', [2] = 'Magic Damage+20', [3] = 'MP+80', [4] = 'Mag. Acc.+20' } },
        Waist = 'Embla Sash', -- 5
        Legs = 'Agwu\'s Slops',
        Feet = 'Volte Gaiters', -- FC 6%
    },
    Cure_Precast = {
        Ear1 = 'Mendi. Earring',
        Feet = 'Vanya Clogs',
    },
    Enhancing_Precast = {
        Waist = 'Siegel Sash',
    },
    Stoneskin_Precast = {
        -- Head = 'Umuthi Hat',
        -- Hands = 'Carapacho Cuffs',
        Waist = 'Siegel Sash',
    },


    Cure = {--I cap is 50, II cap is 30
        Main = 'Bunzi\'s Rod',--I 30
        Sub = 'Ammurapi Shield',
        Ammo = 'Pemphredo Tathlum',
        Neck = 'Nodens Gorget',--I 5
        Ear1 = 'Mendi. Earring',--I 5
        Ear2 = 'Regal Earring',
        -- Hands = 'Telchine Gloves',--I 9
        Ring1 = 'Stikini Ring +1',
        Ring2 = { Name = 'Metamor. Ring +1', AugPath='A' },
        -- Back = 'Aurist\'s Cape +1',
        -- Waist = 'Rumination Sash',
        Feet = 'Vanya Clogs',--I 10
    },
    Self_Cure = {--cap 30
        Waist = 'Gishdubar Sash',
    },
    Regen = {
        Main = 'Bolelabunga',
        Sub = 'Ammurapi Shield',
        -- Body = 'Telchine Chas.',
        Waist = 'Embla Sash',
        -- Legs = 'Telchine Braconi',
        -- Feet = 'Telchine Pigaches',
    },
    Cursna = {
        Ring1 = 'Purity Ring',
		Waist = 'Gishdubar Sash',
        Feet = 'Vanya Clogs',
    },

    Enhancing = {
        Main = 'Bunzi\'s Rod',
        Sub = 'Ammurapi Shield',
        Ammo = 'Pemphredo Tathlum',
        -- Head = 'Befouled Crown',
        Neck = 'Incanter\'s Torque',
        Ear1 = 'Mendi. Earring',
        Ear2 = 'Andoaa Earring',
        -- Body = 'Telchine Chas.',
        Hands = 'Nyame Gauntlets',
        Ring1 = 'Stikini Ring +1',
        Ring2 = { Name = 'Metamor. Ring +1', AugPath='A' },
        Back = 'Solemnity Cape',
        Waist = 'Embla Sash',
        -- Legs = 'Telchine Braconi',
        -- Feet = 'Telchine Pigaches',
    },
    Self_Enhancing = {},
    Skill_Enhancing = {},
    Stoneskin = {
        Neck = 'Nodens Gorget',
        Waist = 'Siegel Sash',
    },
    Phalanx = {},
    Refresh = {
		Waist = 'Gishdubar Sash',
    },
    Self_Refresh = {},

    Enfeebling = {
        Main = 'Bunzi\'s Rod',
        Sub = 'Ammurapi Shield',
        Ammo = 'Pemphredo Tathlum',
        -- Head = 'Befouled Crown',
        Neck = 'Erra Pendant',
        Ear1 = 'Malignance Earring',
        Ear2 = 'Regal Earring',
        Body = 'Arch. Coat +1',
        Hands = 'Regal Cuffs',
        Ring1 = 'Kishar Ring',
        Ring2 = 'Stikini Ring +1',
        -- Back = { Name = 'Aurist\'s Cape +1', AugPath='A' },
        Waist = { Name = 'Acuity Belt +1', AugPath='A' },
        Legs = 'Wicce Chausses +3',
        Feet = 'Wicce Sabots +3',
    },
    Macc = {
        Main = 'Bunzi\'s Rod',
        Sub = 'Ammurapi Shield',
        Ammo = 'Pemphredo Tathlum',
        Head = 'Nyame Helm',
        Neck = 'Src. Stole +1',
        Ear1 = 'Malignance Earring',
        Ear2 = 'Regal Earring',
        Body = 'Spaekona\'s Coat +2',
        Hands = 'Nyame Gauntlets',
        Ring1 = 'Kishar Ring',
        Ring2 = { Name = 'Metamor. Ring +1', AugPath='A' },
        -- Back = { Name = 'Aurist\'s Cape +1', AugPath='A' },
        Waist = { Name = 'Acuity Belt +1', AugPath='A' },
        Legs = 'Agwu\'s Slops',
        -- Feet = { Name = 'Medium\'s Sabots', Augment = { [1] = 'MND+6', [2] = '"Conserve MP"+5', [3] = 'MP+40', [4] = '"Cure" potency +3%' } },
    },

    Drain = {
        Main = 'Bunzi\'s Rod',
        Sub = 'Ammurapi Shield',
        Ammo = 'Pemphredo Tathlum',
        Head = 'Pixie Hairpin +1',
        Neck = 'Erra Pendant',
        Ear1 = 'Malignance Earring',
        Ear2 = 'Regal Earring',
        Body = 'Spaekona\'s Coat +2',
        Ring1 = 'Kishar Ring',
        Ring2 = 'Evanescence Ring',
        -- Back = 'Aurist\'s Cape +1',
        Waist = 'Fucho-no-Obi',
        Legs = 'Agwu\'s Slops',
        Feet = 'Agwu\'s Pigaches',
    },

    Nuke = {
        Main = 'Marin Staff +1',
        Sub = 'Enki Strap',
        Ammo = 'Sroda Tathlum',
        Head = 'Wicce Petasos +3',
        Neck = 'Baetyl Pendant',
        Ear1 = 'Malignance Earring',
        Ear2 = 'Regal Earring',
        Body = 'Spaekona\'s Coat +2',
        Hands = 'Wicce Gloves +3',
        Ring1 = 'Freke Ring',
        Ring2 = { Name = 'Metamor. Ring +1', AugPath='A' },
        Back = { Name = 'Taranus\'s Cape', Augment = { [1] = '"Mag. Atk. Bns."+10', [2] = 'Magic Damage+20', [3] = 'INT+30', [4] = 'Mag. Acc.+20' } },
        Waist = { Name = 'Acuity Belt +1', AugPath='A' },
        Legs = 'Wicce Chausses +3',
        Feet = 'Wicce Sabots +3',
    },
    NukeACC = {
        Waist = { Name = 'Acuity Belt +1', AugPath='A' },
    },
    Burst = {
        Main = 'Bunzi\'s Rod', -- 10 and 0
        Sub = 'Ammurapi Shield',
        Ammo = 'Ghastly Tathlum +1',
        Head = 'Ea Hat', -- 6 and 6
        Neck = 'Src. Stole +1', -- 8 and 0
        Body = 'Wicce Chausses +3',
        Hands = 'Agwu\'s Gages', -- 0 and 6
        Ring1 = 'Freke Ring',
        Ring2 = { Name = 'Metamor. Ring +1', AugPath='A' },
        Back = { Name = 'Taranus\'s Cape', Augment = { [1] = '"Mag. Atk. Bns."+10', [2] = 'Magic Damage+20', [3] = 'INT+30', [4] = 'Mag. Acc.+20' } },
        Waist = { Name = 'Acuity Belt +1', AugPath='A' },
        Legs = 'Wicce Chausses +3',
        Feet = 'Agwu\'s Pigaches', -- 4 and 4
    },
    Helix = {
        Main = 'Bunzi\'s Rod',
        Sub = 'Ammurapi Shield',
        -- Head = 'Mall. Chapeau +2',
        Ear1 = 'Malignance Earring',
        -- Ear2 = 'Wicce Earring +1',
        -- Body = 'Agwu\'s Robe',
        -- Hands = 'Amalric Gages +1',
        -- Back = { Name = 'Taranus\'s Cape', Augment = { [1] = 'Damage taken-5%', [2] = '"Mag. Atk. Bns."+10', [3] = 'Mag. Acc+20', [4] = 'INT+20', [5] = 'Magic Damage +20' } },
        -- Waist = { Name = 'Acuity Belt +1', AugPath='A' },
        -- Legs = 'Agwu\'s Slops',
        -- Feet = 'Amalric Nails +1',
    },
    Death = {
        Main = 'Marin Staff +1',
        Sub = 'Enki Strap',
        Ammo = 'Ghastly Tathlum +1',
        Head = 'Pixie Hairpin +1',
        Neck = 'Sanctity Necklace',
        Ear1 = 'Mendi. Earring',
        Ear2 = 'Regal Earring',
        -- Body = 'Agwu\'s Robe',
        -- Hands = 'Nyame Gauntlets',
        -- Ring1 = 'Archon Ring',
        Ring2 = { Name = 'Metamor. Ring +1', AugPath='A' },
        Back = { Name = 'Taranus\'s Cape', Augment = { [1] = '"Mag. Atk. Bns."+10', [2] = 'Magic Damage+20', [3] = 'INT+30', [4] = 'Mag. Acc.+20' } },
        -- Waist = { Name = 'Acuity Belt +1', AugPath='A' },
        -- Legs = 'Agwu\'s Slops',
        -- Feet = 'Agwu\'s Pigaches',
    },
    Af_Body = {Body = 'Spaekona\'s Coat +2'},
    EmpyLegs = {Legs ='Wicce Chausses +3'},

    Preshot = {
    },
    Midshot = {
        Ear1 = 'Telos Earring',
        Ear2 = 'Crep. Earring',
    },

    Ws_Default = {--myrkr mostly
        -- Ammo = 'Ghastly Tathlum +1',
        -- Head = 'Pixie Hairpin +1',
        -- Neck = 'Sanctity Necklace',
        -- Ear1 = 'Mendi. Earring',
        -- Ear2 = 'Etiolation Earring',
        -- Body = 'Ea Houppelande',
        -- Hands = 'Nyame Gauntlets',
        -- Ring1 = 'Sangoma Ring',
        -- Ring2 = 'Metamor. Ring +1',
        -- Back = 'Aurist\'s Cape +1',
        -- Waist = 'Shinjutsu-no-Obi +1',
        -- Legs = 'Wicce Chausses +3',
        -- Feet = 'Nyame Sollerets',
    },
    Ws_Hybrid = {
    },
    Ws_Acc = {
    },

    TH = {
        Ammo = 'Per. Lucky Egg',
        -- Head = 'Wh. Rarab Cap +1',
        -- Legs = { Name = 'Chironic Hose', Augment = { [1] = 'Weapon Skill Acc.+4', [2] = '"Rapid Shot"+3', [3] = '"Treasure Hunter"+2', [4] = 'Accuracy+1', [5] = '"Mag. Atk. Bns."+9', [6] = 'Attack+1', [7] = 'Mag. Acc.+9' } },
        Feet = { Name = 'Chironic Slippers', Augment = { [1] = 'Weapon skill damage +2%', [2] = '"Treasure Hunter"+2', [3] = '"Dual Wield"+1' } },
        Waist = 'Chaac Belt',
	},
    Movement = {
        Ring1 = 'Shneddick Ring',
	},
    test_relic = {
        Hands = 'Spae. Gloves +2',
        Legs = 'Spae. Tonban +2',
    },
    test_af = {
        Legs = 'Arch. Tonban +1',
        Feet = 'Arch. Sabots +1',
    }
,
    ['test'] = {
        Main = { Name = 'Bunzi\'s Rod', AugPath='A' },
        Ammo = 'Pemphredo Tathlum',
        Head = 'Agwu\'s Cap',
        Neck = { Name = 'Loricate Torque +1', AugPath='A' },
        Ear1 = 'Eabani Earring',
        Ring1 = 'Stikini Ring +1',
        Ring2 = { Name = 'Metamor. Ring +1', AugPath='A' },
        Back = { Name = 'Taranus\'s Cape', Augment = { [1] = '"Mag. Atk. Bns."+10', [2] = 'Magic Damage+20', [3] = 'INT+30', [4] = 'Mag. Acc.+20' } },
        Waist = 'Gishdubar Sash',
        Legs = 'Agwu\'s Slops',
        Feet = 'Volte Gaiters',
    }};
profile.Sets = sets;

profile.Packer = {
    -- {Name = 'Tropical Crepe', Quantity = 'all'},
    {Name = 'Rolan. Daifuku', Quantity = 'all'},
};

profile.OnLoad = function()
	gSettings.AllowAddSet = true;
    gcinclude.Initialize();

    AshitaCore:GetChatManager():QueueCommand(1, '/macro book 1');
    AshitaCore:GetChatManager():QueueCommand(1, '/macro set 5');
    (function() AshitaCore:GetChatManager():QueueCommand(-1, '/lockstyleset 21') end):once(5);
end

profile.OnUnload = function()
    gcinclude.Unload();
end

profile.HandleCommand = function(args)
    gcinclude.HandleCommands(args);
end

profile.HandleDefault = function()
    local player = gData.GetPlayer();

    if (gcdisplay.GetToggle('Death') == true) and (player.MPP > 50) then
        gFunc.EquipSet(sets.Death);
        return;
    end

    gFunc.EquipSet(sets.Idle);

    if (player.Status == 'Engaged') then
        gFunc.EquipSet(sets.Tp_Default)
        if (gcdisplay.GetCycle('MeleeSet') ~= 'Default') then
            gFunc.EquipSet('Tp_' .. gcdisplay.GetCycle('MeleeSet')) end
		if (gcdisplay.GetToggle('TH') == true) then gFunc.EquipSet(sets.TH) end
    elseif (player.Status == 'Resting') then
        gFunc.EquipSet(sets.Resting);
    elseif (player.IsMoving == true) then
		gFunc.EquipSet(sets.Movement);
    end

    gcinclude.CheckDefault ();
    if (gcdisplay.GetCycle('Weapon') == 'Staff') then
        gFunc.EquipSet(sets.Idle_Staff);
    end
    if (gcdisplay.GetToggle('DTset') == true) then gFunc.EquipSet(sets.Dt) end;
    if (gcdisplay.GetToggle('Kite') == true) then gFunc.EquipSet(sets.Movement) end;
end

profile.HandleAbility = function()
    local ability = gData.GetAction();

    gcinclude.CheckCancels();
end

profile.HandleItem = function()
    local item = gData.GetAction();

	if string.match(item.Name, 'Holy Water') then gFunc.EquipSet(gcinclude.sets.Holy_Water) end
end

profile.HandlePrecast = function()
    local spell = gData.GetAction();

    if (gcdisplay.GetToggle('Death') == true) then
        gFunc.EquipSet(sets.Death);
    else
        gFunc.EquipSet(sets.Precast)

        if (spell.Skill == 'Enhancing Magic') then
            gFunc.EquipSet(sets.Enhancing_Precast);

            if string.contains(spell.Name, 'Stoneskin') then
                gFunc.EquipSet(sets.Stoneskin_Precast);
            end
        elseif (spell.Skill == 'Healing Magic') then
            gFunc.EquipSet(sets.Cure_Precast);
        end

        gcinclude.CheckCancels();
        if (gcdisplay.GetCycle('Weapon') == 'Staff') then
            gFunc.EquipSet(sets.Idle_Staff);
        end
    end
end

profile.HandleMidcast = function()
    local player = gData.GetPlayer();
    local weather = gData.GetEnvironment();
    local spell = gData.GetAction();
    local target = gData.GetActionTarget();
    local me = AshitaCore:GetMemoryManager():GetParty():GetMemberName(0);
    local mw = gData.GetBuffCount('Manawell');

    if (gcdisplay.GetToggle('Death') == true) then
        gFunc.EquipSet(sets.Death);
        if (spell.Element == weather.WeatherElement) or (spell.Element == weather.DayElement) then
            gFunc.Equip('Waist', 'Hachirin-no-Obi');
        end
    else
        if (spell.Skill == 'Enhancing Magic') then
            gFunc.EquipSet(sets.Enhancing);
            if (target.Name == me) then
                gFunc.EquipSet(sets.Self_Enhancing);
            end

            if string.match(spell.Name, 'Phalanx') then
                gFunc.EquipSet(sets.Phalanx);
            elseif string.match(spell.Name, 'Stoneskin') then
                gFunc.EquipSet(sets.Stoneskin);
            elseif string.contains(spell.Name, 'Regen') then
            gFunc.EquipSet(sets.Regen);
            elseif string.contains(spell.Name, 'Refresh') then
                gFunc.EquipSet(sets.Refresh);
                if (target.Name == me) then
                    gFunc.EquipSet(sets.Self_Refresh);
                end
            end
        elseif (spell.Skill == 'Healing Magic') then
            gFunc.EquipSet(sets.Cure);
            if (target.Name == me) then
                gFunc.EquipSet(sets.Self_Cure);
            end
            if string.match(spell.Name, 'Cursna') then
                gFunc.EquipSet(sets.Cursna);
            end
        elseif (spell.Skill == 'Elemental Magic') then
            gFunc.EquipSet(sets.Nuke);

            if (gcdisplay.GetCycle('NukeSet') == 'Macc') then
                gFunc.EquipSet(sets.NukeACC);
            end
            if (gcdisplay.GetToggle('Burst') == true) then
                gFunc.EquipSet(sets.Burst);
            end
            if (spell.Element == weather.WeatherElement) or (spell.Element == weather.DayElement) then
                gFunc.Equip('Waist', 'Hachirin-no-Obi');
            end
            if string.match(spell.Name, 'helix') then
                gFunc.EquipSet(sets.Helix);
                if (gcdisplay.GetToggle('Burst') == true) then
                    gFunc.EquipSet(sets.Burst);
                end
            end
            if (player.MPP <= 40) and (mw == 0) then
                gFunc.EquipSet(sets.Af_Body);
            end
            if string.contains(spell.Name, 'ja') then
                gFunc.EquipSet(sets.EmpyLegs);
            end
        elseif (spell.Skill == 'Enfeebling Magic') then
            gFunc.EquipSet(sets.Enfeebling);
            if (gcdisplay.GetCycle('NukeSet') == 'Macc') then
                gFunc.EquipSet(sets.Macc);
            end
        elseif (spell.Skill == 'Dark Magic') then
            gFunc.EquipSet(sets.Macc);
            if (string.contains(spell.Name, 'Aspir') or string.contains(spell.Name, 'Drain')) then
                gFunc.EquipSet(sets.Drain);
            end
        end

        if (gcdisplay.GetCycle('Weapon') == 'Staff') then
            gFunc.EquipSet(sets.Idle_Staff);
        end
    end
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
        if (gcdisplay.GetCycle('MeleeSet') ~= 'Default') then
        gFunc.EquipSet('Ws_' .. gcdisplay.GetCycle('MeleeSet')) end

        if string.match(ws.Name, 'Chant du Cygne') then
            gFunc.EquipSet(sets.Chant_Default)
            if (gcdisplay.GetCycle('MeleeSet') ~= 'Default') then
            gFunc.EquipSet('Chant_' .. gcdisplay.GetCycle('MeleeSet')); end
	    elseif string.match(ws.Name, 'Savage Blade') then
            gFunc.EquipSet(sets.Savage_Default)
            if (gcdisplay.GetCycle('MeleeSet') ~= 'Default') then
            gFunc.EquipSet('Savage_' .. gcdisplay.GetCycle('MeleeSet')); end
        end
    end
end

return profile;
