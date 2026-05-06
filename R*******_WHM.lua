local profile = {};
gcinclude = gFunc.LoadFile('common\\gcinclude.lua');

local sets = {
    Idle = {
        -- Main = 'Daybreak',
        -- Sub = 'Ammurapi Shield',
        -- Ammo = 'Staunch Tathlum',
        Head = 'Ebers Cap +3',
        Neck = 'Loricate Torque +1',
        Ear1 = 'Eabani Earring',
        Ear2 = 'Mimir Earring',
        Body = 'Ebers Bliaut +3',
        Hands = 'Nyame Gauntlets',
        -- -- Ring1 = 'Stikini Ring +1',
        Ring2 = { Name = 'Metamor. Ring +1', AugPath='A' },
        Waist = 'Gishdubar Sash',
        Legs = 'Ebers Pant. +3',
        Feet = 'Ebers Duckbills +3',
    },
    Resting = {},
    Idle_Regen = {
        -- Neck = 'Bathy Choker +1',
        Ear1 = 'Infused Earring',
        Ring2 = 'Chirich Ring +1',
    },
    Idle_Refresh = { --11 Refresh
        Main = 'Daybreak', --1
        Sub = 'Diamond Aspis',
        Ammo = 'Homiliary', --1
        Head = { Name = 'Chironic Hat', Augment = { [1] = 'Mag. Acc.+8', [2] = 'STR+6', [3] = 'CHR+7', [4] = '"Mag. Atk. Bns."+8', [5] = '"Refresh"+1' } }, --1
        Neck = { Name = 'Loricate Torque +1', AugPath='A' },
        Ear1 = 'Moonshade Earring',
        Ear2 = 'Eabani Earring',
        Body = 'Ebers Bliaut +3', -- 3
        Hands = { Name = 'Chironic Gloves', Augment = { [1] = '"Mag. Atk. Bns."+14', [2] = '"Refresh"+1', [3] = 'AGI+9', [4] = 'Mag. Acc.+25' } }, --1
        Ring1 = 'Stikini Ring +1',
        Ring2 = 'Murky Ring',
        Back = 'Solemnity Cape',
        Waist = 'Carrier\'s Sash',
        Legs = { Name = 'Chironic Hose', Augment = { [1] = '"Mag. Atk. Bns."+12', [2] = 'Mag. Acc.+12', [3] = 'Pet: Attack+24', [4] = '"Refresh"+2', [5] = 'Pet: Rng.Atk.+24', [6] = 'Pet: STR+4' } }, --2
        Feet = { Name = 'Chironic Slippers', Augment = { [1] = '"Fast Cast"+3', [2] = '"Cure" potency +2%', [3] = 'Accuracy+2', [4] = '"Refresh"+2', [5] = 'Attack+2' } }, --2
    },
    Town = {
        Main = 'Yagrush',
        Sub = 'Ammurapi Shield',
        Ammo = 'Staunch Tathlum',
        Head = 'Ebers Cap +3',
        Neck = 'Loricate Torque +1',
        Ear1 = 'Eabani Earring',
        Ear2 = 'Mimir Earring',
        Body = 'Ebers Bliaut +3',
        Hands = 'Ebers Mitts +3',
        Ring1 = 'Shneddick Ring',
        Ring2 = { Name = 'Metamor. Ring +1', AugPath='A' },
        Waist = 'Gishdubar Sash',
        Legs = 'Ebers Pant. +3',
        Feet = 'Ebers Duckbills +3',
    },

    Dt = {
        Main = 'Malignance Pole',
        -- Sub = '',
        Ammo = 'Staunch Tathlum',
        Head = 'Nyame Helm',
        Neck = { Name = 'Loricate Torque +1', AugPath='A' },
        -- Ear1 = 'Etiolation Earring',
        Ear2 = 'Eabani Earring',
        Body = 'Nyame Mail',
        Hands = 'Nyame Gauntlets',
        Ring1 = 'Murky Ring',
        Ring2 = 'Gelatinous Ring +1',
        Waist = 'Carrier\'s Sash',
        Legs = 'Chironic hose',
        Feet = 'Nyame Sollerets',
    },

    Tp_Default = {
        Main = 'Maxentius',
        -- Sub = 'Genmei Shield',
        Ammo = 'Staunch Tathlum',
        Head = 'Blistering Sallet +1',
        Neck = 'Sanctity Necklace',
        Ear1 = 'Brutal Earring',
        Ear2 = 'Telos Earring',
        Body = 'Nyame Mail',
        Hands = 'Nyame Gauntlets',
        Ring1 = 'Cacoethic Ring',
        Ring2 = 'Chirich Ring +1',
        Waist = 'Eschan Stone',
        Legs = 'Nyame Flanchard',
        Feet = 'Nyame Sollerets',
    },
    Tp_Hybrid = {
    },
    Tp_Acc = {
        -- Ear1 = 'Digni. Earring',
        -- Ring1 = 'Cacoethic Ring +1',
        Ring2 = 'Chirich Ring +1',
    },


    Precast = { --60fc
        Main = { Name = 'Gada', Augment = { [1] = '"Fast Cast"+5', [2] = 'Mag. Acc.+2', [3] = 'Weapon skill damage +3%', [4] = 'DMG:+7', [5] = '"Mag. Atk. Bns."+2' } }, -- 5
        -- Sub = 'Clerisy Strap +1',
        Range = 'displaced',
        Ammo = 'Impatiens', --2qc
        Head = 'Ebers Cap +3', -- 13fc
        Neck = 'Clr. Torque +1',
        Ear1 = 'Loquac. Earring', -- 2
        Ear2 = 'Malignance Earring',
        Body = 'Inyanga Jubbah +2', -- 14
        Hands = { Name = 'Fanatic Gloves', Augment = { [1] = '"Conserve MP"+3', [2] = 'MP+35', [3] = '"Fast Cast"+3' } }, --3
        Ring1 = 'Lebeche Ring',-- QM 2
        Ring2 = 'Kishar Ring',--4
        Back = 'Perimede Cape', --4qc
        Waist = 'Witful Belt', --3, --3qc
        Legs = 'Aya. Cosciales +2',--6
        Feet = 'Regal Pumps +1',--H3, 4+1-3fc
    },
    Cure_Precast = {
        Main = { Name = 'Gada', Augment = { [1] = '"Fast Cast"+5', [2] = 'Mag. Acc.+2', [3] = 'Weapon skill damage +3%', [4] = 'DMG:+7', [5] = '"Mag. Atk. Bns."+2' } },
        Sub = 'Sors Shield',
        Range = 'displaced',
        Ammo = 'Impatiens', --2qc
        Head = { Name = 'Vanya Hood', AugPath='D' },
        Neck = 'Clr. Torque +1',
        Ear1 = 'Glorious Earring',
        Ear2 = 'Nourish. Earring +1',--I 3, +3~4
        Body = 'Inyanga Jubbah +2', -- 14
        Ring1 = 'Lebeche Ring',
        Ring2 = 'Kishar Ring',--4

        Legs = 'Ebers Pant. +3',
        Waist = 'Witful Belt', --3, --3qc
        Feet = { Name = 'Vanya Clogs', AugPath='D'},

    },
    Enhancing_Precast = {
        -- Main = 'Beneficus',
        Sub = 'Ammurapi Shield',
        Ammo = 'Pemphredo Tathlum',
        Head = 'Ebers Cap +3',
        Neck = 'Incanter\'s Torque',
        Ear1 = 'Andoaa Earring',
        Ear2 = 'Mimir Earring',
        Body = 'Ebers Bliaut +3',
        Hands = 'Ebers Mitts +3',
        Ring1 = 'Stikini Ring +1',
        Ring2 = 'Stikini Ring +1',
        Back = 'Alaunus\'s Cape',
        Waist = 'Embla Sash',
        Legs = 'Piety Pantaln. +2',
        Feet = 'Ebers Duckbills +3',
    },
    Stoneskin_Precast = {
        Main = { Name = 'Gada', Augment = { [1] = '"Fast Cast"+5', [2] = 'Mag. Acc.+2', [3] = 'Weapon skill damage +3%', [4] = 'DMG:+7', [5] = '"Mag. Atk. Bns."+2' } },
        Sub = 'Ammurapi Shield',
        Ammo = 'Pemphredo Tathlum',
        -- Head = 'Telchine Cap',
        Neck = 'Nodens Gorget',
        -- Ear1 = 'Earthcry Earring',
        Ear2 = 'Mimir Earring',
        -- Body = 'Telchine Chas.',
        -- Hands = 'Telchine Gloves',
        Ring1 = 'Stikini Ring +1',
        Ring2 = 'Stikini Ring +1',
        Back = 'Solemnity Cape',
        Waist = 'Siegel Sash',
        Legs = 'Shedir Seraweels',
        Feet = 'Theo. Duckbills +2',
    },
    Dispelga_Precast = {
        Main = 'Daybreak',
    },
    Impact_Precast = {
        Head = 'displaced',
        Body = 'Crepuscular Cloak',
    },
    Impact = {
        Sub = 'Ammurapi Shield',
        -- Range = 'Ullr',
        Head = 'displaced',
        -- Neck = ' Dls. Torque +2',
        Ear1 = 'Malignance Earring',
        Ear2 = 'Snotra Earring',
        Body = 'Crepuscular Cloak',
        -- Hands = 'Leth. Ganth. +3',
        Ring1 = 'Stikini Ring +1',
        Ring2 = { Name = 'Metamor. Ring +1', AugPath='A' },
        -- Back = '',
        Waist = 'Acuity Belt +1',
        -- Legs = 'Leth Fuseau +3',
        -- Feet = 'Leth. Houseaux +3',
    },
    Cure = {--I cap is 50, II cap is 30
        Main = 'Queller Rod',
        Sub = 'Sors Shield',
        Head = 'Ebers Cap +3',
        Ammo = 'Pemphredo Tathlum',
        Neck = 'Clr. Torque +1',
        Ear1 = 'Glorious Earring',
        Ear2 = 'Nourish. Earring +1',--I 3, +3~4
        Body = 'Ebers Bliaut +3',
        Hands = 'Theophany Mitts +2',
        Ring1 = 'Stikini Ring +1',
        Ring2 = { Name = 'Metamor. Ring +1', AugPath='A' },
        Back = 'Alaunus\'s Cape',
        -- Waist = 'Rumination Sash',
        Legs = 'Ebers Pant. +3',
        Feet = { Name = 'Vanya Clogs', AugPath='D'},
    },
    Self_Cure = {--cap 30
        Waist = 'Gishdubar Sash',
    },
    Regen = {
        Main = 'Bolelabunga',
        Sub = 'Ammurapi Shield',
        Ammo = 'Pemphredo Tathlum',
        Head = 'Inyanga Tiara +2',
        Neck = 'Incanter\'s Torque',
        -- Ear1 = 'Magnetic Earring',
        -- Ear2 = 'Gifted Earring',
        Body = 'Piety Bliaut +2',
        Hands = 'Ebers Mitts +3',
        Ring1 = 'Mephitas\'s Ring', -- Need to upgrade to +1
        Ring2 = 'Stikini Ring +1', -- No second ring specified
        Back = 'Solemnity Cape',
        Waist = 'Embla Sash',
        Legs = 'Th. Pantaloons +2',
        Feet = 'Bunzi\'s Sabots',
    },
    Cursna = {
        Main = 'Yagrush', -- or 'Gambanteinn' depending on your preference
        Sub = 'Thuellaic Ecu +1',          -- Sub weapon not specified, can add Shield if needed
        Ammo = 'Pemphredo Tathlum',
        Head = { Name = 'Vanya Hood', AugPath='B' },
        Neck = 'Debilis Medallion',
        Ear1 = 'Meili Earring',
        Ear2 = 'Ebers Earring +1',
        Body = 'Ebers Bliaut +3',
        Hands = 'Fanatic Gloves',
        Ring1 = 'Haoma\'s Ring',
        Ring2 = 'Menelaus\'s Ring',
        Back = 'Alaunus\'s Cape',
        Waist = 'Bishop\'s Sash',
        Legs = 'Th. Pantaloons +2',
        Feet = { Name = 'Vanya Clogs', AugPath='B'},
    },

    Erase = {
        Main = 'Yagrush',
        Neck = 'Clr. Torque +1',
        Hands = 'Ebers Mitts +3',
        Legs = 'Ebers Pant. +3',
        Back = 'Mending Cape',
    },

    Barspells = {
        -- Main = 'Beneficus',
        Head = 'Ebers Cap +3',
        -- Ear1 = ''
        Ear2 = 'Mimir Earring',
        Body = 'Ebers Bliaut +3',
        Hands = 'Ebers Mitts +3',
        Back = 'Alaunus\'s Cape',
        Legs = 'Piety Pantaln. +2',
        Feet = 'Ebers Duckbills +3',

    },

    Enhancing = {
        Main = 'Gada',
        Sub = 'Ammurapi Shield',
        Ammo = 'Pemphredo Tathlum',
        Head = 'Ebers Cap +3',
        Neck = 'Incanter\'s Torque',
        -- Ear1 = 'Andoaa Earring',
        Ear2 = 'Mimir Earring',
        Body = 'Ebers Bliaut +3',
        Hands = 'Ebers Mitts +3',
        Ring1 = 'Stikini Ring +1',
        Ring2 = { Name = 'Metamor. Ring +1', AugPath='A' },
        Back = 'Solemnity Cape',
        Waist = 'Embla Sash',
        Legs = 'Piety Pantaln. +2',
        Feet = 'Ebers Duckbills +3',
    },
    Self_Enhancing = {},
    Skill_Enhancing = {},
    Stoneskin = {
        Neck = 'Nodens Gorget',
        -- Waist = 'Siegel Sash',
    },
    Phalanx = {},
    Refresh = {
		Waist = 'Gishdubar Sash',
    },
    Self_Refresh = {},

    Enfeebling = {
        Main = 'Yagrush',
        Sub = 'Ammurapi Shield',
        Ammo = 'Pemphredo Tathlum',
        Head = 'Theophany Cap +2',
        Neck = 'Erra Pendant',
        Ear1 = 'Ebers Earring +1',
        Ear2 = 'Malignance Earring',
        Body = 'Theo. Bliaut +2',
        Hands = 'Theophany Mitts +2',
        Ring1 = 'Stikini Ring +1',
        Ring2 = { Name = 'Metamor. Ring +1', AugPath='A' },
        Back = 'Alaunus\'s Cape',
        Waist = 'Obstin. Sash',
        Legs = { Name = 'Chironic Hose', Augment = { [1] = '"Mag. Atk. Bns."+12', [2] = 'Mag. Acc.+12', [3] = 'Pet: Attack+24', [4] = '"Refresh"+2', [5] = 'Pet: Rng.Atk.+24', [6] = 'Pet: STR+4' } }, --2
        Feet = 'Theo. Duckbills +2',
    },

    Aquaveil = {
        -- Main = 'Vadose Rod',
        Sub = 'Ammurapi Shield',
        Ammo = 'Staunch Tathlum',
        Head = 'Chironic Hat',
        Neck = 'Dls. Torque +2',
        -- Ear1 = 'Halasz Earring',
        -- Ear2 = 'Magnetic Earring',
        -- Body = 'Ros. Jaseran +1',
        Hands = 'Regal Cuffs',
        Ring1 = 'Freke Ring',
        Ring2 = 'Murky Ring',
        Back = 'Sucellos\'s Cape', -- 10%PDT
        Waist = 'Emphatikos Rope',
        Legs = 'Shedir Seraweels',
        Feet = 'Theo. Duckbills +2',
    },

    Drain = {
        Main = 'Bunzi\'s Rod',
        Sub = 'Ammurapi Shield',
        Ammo = 'Pemphredo Tathlum',
        Neck = 'Erra Pendant',
        Ear1 = 'Regal Earring',
        Ear2 = 'Malignance Earring',
        Ring1 = 'Kishar Ring',
        Ring2 = { Name = 'Metamor. Ring +1', AugPath='A' },
        -- Back = 'Aurist\'s Cape +1',
        Waist = 'Fucho-no-Obi',
    },

    Nuke = {
        Main = 'Bunzi\'s Rod',
        Sub = 'Ammurapi Shield',
        Ammo = 'Pemphredo Tathlum',
        Neck = 'Baetyl Pendant',
        Ear1 = 'Regal Earring',
        Ear2 = 'Malignance Earring',
        -- Ring1 = 'Shiva Ring +1',
        Ring2 = { Name = 'Metamor. Ring +1', AugPath='A' },
        Waist = 'Eschan Stone',
        -- Feet = 'Volte Gaiters',
    },
    NukeACC = {
        Waist = { Name = 'Acuity Belt +1', AugPath='A' },
    },

    Devotion = {
        Head = 'Piety Cap',
    },

    Preshot = {
    },
    Midshot = {
        Ear1 = 'Telos Earring',
        Ear2 = 'Crep. Earring',
    },

    Ws_Default = {
        -- Ammo = 'Voluspa Tathlum',
        Head = 'Nyame Helm',
        Neck = 'Fotia Gorget',
        Ear1 = 'Telos Earring',
        -- Ear2 = 'Digni. Earring',
        Body = 'Nyame Mail',
        Hands = 'Nyame Gauntlets',
        -- Ring1 = 'Cacoethic Ring +1',
        -- Ring2 = 'Karieyh Ring +1',
        Back = 'Solemnity Cape',
        Waist = 'Fotia Belt',
        Legs = 'Nyame Flanchard',
        Feet = 'Nyame Sollerets',
    },
    Ws_Hybrid = {
    },
    Ws_Acc = {
    },
    Cataclysm_Default = {
        Ammo = 'Pemphredo Tathlum',
        -- Head = 'Pixie Hairpin +1',
        Neck = 'Sanctity Necklace',
        Ear1 = 'Malignance Earring',
        -- Ear2 = 'Crematio Earring',
        Body = 'Nyame Mail',
        Hands = 'Nyame Gauntlets',
        -- Ring1 = 'Shiva Ring +1',
        -- Ring2 = 'Karieyh Ring +1',
        -- Back = 'Lugh\'s Cape',
        Waist = 'Eschan Stone',
        Legs = 'Nyame Flanchard',
        Feet = 'Nyame Sollerets',
    },
    Cataclysm_Hybrid = {
    },
    Cataclysm_Acc = {
    },

    TH = {
        Ammo = 'Per. Lucky Egg',
        -- Head = 'Wh. Rarab Cap +1',
        -- Hands = { Name = 'Chironic Gloves', Augment = { [1] = 'Pet: DEX+10', [2] = 'Mag. Acc.+9', [3] = 'Pet: Crit.hit rate +2', [4] = '"Mag. Atk. Bns."+9', [5] = '"Treasure Hunter"+1' } },
        -- Legs = { Name = 'Chironic Hose', Augment = { [1] = 'Weapon Skill Acc.+4', [2] = '"Rapid Shot"+3', [3] = '"Treasure Hunter"+2', [4] = 'Accuracy+1', [5] = '"Mag. Atk. Bns."+9', [6] = 'Attack+1', [7] = 'Mag. Acc.+9' } },
        Feet = { Name = 'Chironic Slippers', Augment = { [1] = 'Weapon skill damage +2%', [2] = '"Treasure Hunter"+2', [3] = '"Dual Wield"+1' } },
        Waist = 'Chaac Belt',
	},
    Movement = {
        Ring1 = 'Shneddick Ring',
	},
    ['test'] = {
        Main = { Name = 'Gada', Augment = { [1] = '"Fast Cast"+5', [2] = 'Mag. Acc.+2', [3] = 'Weapon skill damage +3%', [4] = 'DMG:+7', [5] = '"Mag. Atk. Bns."+2' } },
        Sub = 'Ammurapi Shield',
        Ammo = 'Staunch Tathlum',
        Head = 'Ebers Cap +3',
        Neck = { Name = 'Loricate Torque +1', AugPath='A' },
        Ear1 = 'Eabani Earring',
        Ear2 = 'Mimir Earring',
        Body = 'Ebers Bliaut +3',
        Hands = 'Ebers Mitts +3',
        Ring1 = 'Shneddick Ring',
        Ring2 = { Name = 'Metamor. Ring +1', AugPath='A' },
        Back = 'Alaunus\'s Cape',
        Waist = 'Gishdubar Sash',
        Legs = 'Ebers Pant. +3',
        Feet = 'Ebers Duckbills +3',
    },
};

local erase_spells = {
    Paralyna = true,
    Poisona = true,
    Blindna = true,
    Silena = true,
    Stona = true,
    Viruna = true,
    Erase = true,
}

profile.Sets = sets;

profile.Packer = {

};

profile.OnLoad = function()
	gSettings.AllowAddSet = true;
    gcinclude.Initialize();

    AshitaCore:GetChatManager():QueueCommand(1, '/macro book 8');
    AshitaCore:GetChatManager():QueueCommand(1, '/macro set 9');
    (function() AshitaCore:GetChatManager():QueueCommand(-1, '/lockstyleset 16') end):once(5);
end

profile.OnUnload = function()
    gcinclude.Unload();
end

profile.HandleCommand = function(args)
    gcinclude.HandleCommands(args);
end

profile.HandleDefault = function()
    local player = gData.GetPlayer();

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
    if (gcdisplay.GetToggle('DTset') == true) then gFunc.EquipSet(sets.Dt) end;
    if (gcdisplay.GetToggle('Kite') == true) then gFunc.EquipSet(sets.Movement) end;
end

profile.HandleAbility = function()
    local ability = gData.GetAction();
    if ability.Name == 'Devotion' then gFunc.EquipSet(sets.Devotion);
    -- elseif ability.Name == 'Benediction' then gFunc.EquipSet(sets.Devotion);
    end
    gcinclude.CheckCancels();
end

profile.HandleItem = function()
    local item = gData.GetAction();

	if string.match(item.Name, 'Holy Water') then gFunc.EquipSet(gcinclude.sets.Holy_Water) end
end

profile.HandlePrecast = function()
    local spell = gData.GetAction();

    gFunc.EquipSet(sets.Precast);

    if string.match(spell.Name, 'Impact') then
        gFunc.EquipSet(sets.Impact_Precast)
    end

    if (spell.Skill == 'Enhancing Magic') then
        gFunc.EquipSet(sets.Enhancing_Precast);

        if string.match(spell.Name, 'Stoneskin') then
            gFunc.EquipSet(sets.Stoneskin_Precast);
        end
    elseif (spell.Skill == 'Healing Magic') then
        gFunc.EquipSet(sets.Cure_Precast);
    elseif (spell.Skill == 'Enfeebling Magic') then
        if string.match(spell.Name, 'Dispelga') then
            gFunc.EquipSet(sets.Dispelga_Precast)
        end
    end

    gcinclude.CheckCancels();
end

profile.HandleMidcast = function()
    local player = gData.GetPlayer();
    local weather = gData.GetEnvironment();
    local spell = gData.GetAction();
    local target = gData.GetActionTarget();
    local me = AshitaCore:GetMemoryManager():GetParty():GetMemberName(0);

    if spell.Name:match('na$') or spell.Name == 'Erase' then
        gFunc.EquipSet(sets.Erase)
    elseif spell.Name:match('^Bar') then
        gFunc.EquipSet(sets.Barspells);
    elseif (spell.Skill == 'Enhancing Magic') then
        gFunc.EquipSet(sets.Enhancing);
        if (target.Name == me) then
            gFunc.EquipSet(sets.Self_Enhancing);
        end

        if string.match(spell.Name, 'Phalanx') then
            gFunc.EquipSet(sets.Phalanx);
        elseif string.match(spell.Name, 'Aquaveil') then
            gFunc.EquipSet(sets.Aquaveil);
        elseif string.match(spell.Name, 'Stoneskin') then
            gFunc.EquipSet(sets.Stoneskin);
        elseif string.match(spell.Name, 'Regen') or string.match(spell.Name, 'Regen II') or string.match(spell.Name, 'Regen III') or string.match(spell.Name, 'Regen IV') then
            gFunc.EquipSet(sets.Regen);
        elseif string.match(spell.Name, 'Refresh') then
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
        if (spell.Element == weather.WeatherElement) or (spell.Element == weather.DayElement) then
            gFunc.Equip('Waist', 'Hachirin-no-Obi');
        end
    elseif (spell.Skill == 'Enfeebling Magic') then
        gFunc.EquipSet(sets.Enfeebling);
            if string.match(spell.Name, 'Dispelga') then
                gFunc.Equip('Main', 'Daybreak');
            end
    elseif (spell.Skill == 'Dark Magic') then
        gFunc.EquipSet(sets.Enfeebling); -- mostly macc anyways
        if (string.match(spell.Name, 'Aspir') or string.match(spell.Name, 'Drain')) then
            gFunc.EquipSet(sets.Drain);
        end
        if string.match(spell.Name, 'Impact') then
            gFunc.EquipSet(sets.Impact);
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

        if string.match(ws.Name, 'Cataclysm') then
            gFunc.EquipSet(sets.Cataclysm_Default)
            if (gcdisplay.GetCycle('MeleeSet') ~= 'Default') then
            gFunc.EquipSet('Cataclysm_' .. gcdisplay.GetCycle('MeleeSet')); end
        end
    end
end

return profile;
