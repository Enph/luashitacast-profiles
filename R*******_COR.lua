local profile = {};
gcinclude = gFunc.LoadFile('common\\gcinclude.lua');

local sets = {

    Idle = {
        Main = 'Naegling',
        Range = 'Compensator',
        -- Ammo = 'Decimating Bullet',
        Head = 'Malignance Chapeau',
        Neck = 'Loricate Torque +1',
        Ear1 = 'Eabani Earring',
        -- Ear2 = 'Etiolation Earring',
        Body = 'Nyame Mail',
        Hands = 'Malignance Gloves',
        Ring1 = 'Murky Ring',
        -- Ring2 = 'Karieyh Ring +1',
        Back = 'Solemnity Cape',
        Waist = 'Flume Belt',
        Legs = 'Nyame Flanchard',
        Feet = 'Nyame Sollerets',
    },
    Idle_TPgun = {
        Main = 'Naegling',
        Range = 'Anarchy +2',
    },
    Resting = {},
    Idle_Regen = {
        Head = 'Meghanada Visor +2',
        -- Neck = 'Bathy Choker +1',
        Ear1 = 'Infused Earring',
        Body = 'Meg. Cuirie +2',
        Hands = 'Meg. Gloves +2',
        Ring1 = 'Chirich Ring',
        Ring2 = 'Chirich Ring +1',
        Legs = 'Meg. Chausses +2',
        Feet = 'Meg. Jam. +2',
    },
    Idle_Refresh = {
        -- Head = 'Rawhide Mask',
        Ring2 = 'Stikini Ring +1',
    },
    Town = {
        Main = 'Naegling',
        Sub = 'Nusku Shield',
        -- Range = 'Death Penalty',
        -- Ammo = 'Living Bullet',
        Head = 'Malignance Chapeau',
        -- Neck = 'Bathy Choker +1',
        Body = 'Chasseur\'s Frac +2',
        Hands = 'Malignance Gloves',
        Ring1 = 'Shneddick Ring',
        Ring2 = 'Chirich Ring +1',
        Legs = 'Malignance Tights',
        Feet = 'Malignance Boots',
    },

    Dt = {
        Head = 'Nyame Helm',
        Neck = { Name = 'Loricate Torque +1', AugPath='A' },
        -- Ear1 = { Name = 'Odnowa Earring +1', AugPath='A' },
        Ear1 = 'Malignance Earring',
        Ear2 = 'Eabani Earring',
        Body = 'Nyame Mail',
        Hands = 'Nyame Gauntlets',
        Ring1 = 'Murky Ring',
        Ring2 = { Name = 'Gelatinous Ring +1', AugPath='A' },
        Back = 'Solemnity Cape',
        Waist = 'Flume Belt',
        Legs = 'Nyame Flanchard',
        Feet = 'Nyame Sollerets',
    },

    Tp_Default = {
        -- Ammo = 'Decimating Bullet',
        Ammo = 'Bronze Bullet',
        Head = 'Malignance Chapeau',
        Neck = 'Iskur Gorget',
        Ear1 = 'Suppanomimi',
        Ear2 = 'Dedition Earring',
        Body = 'Malignance Tabard',
        Hands = 'Malignance Gloves',
        Ring1 = 'Chirich Ring +1',
        Ring2 = 'Epona\'s Ring',
        -- Back = 'Solemnity Cape', -- Camulus's Mantle DEX Dual Wield
        Waist = { Name = 'Sailfi Belt +1', AugPath='A' },
        Legs = 'Chas. Culottes +2',
        Feet = 'Malignance Boots',
    },
    Tp_Hybrid = {
        Head = 'Malignance Chapeau',
        -- Neck = 'Comm. Charm +1',
        Hands = 'Malignance Gloves',
    },
    Tp_Acc = {
        Head = 'Malignance Chapeau',
        Body = 'Nyame Mail',
        Hands = 'Malignance Gloves',
        -- Ring1 = 'Cacoethic Ring +1',
        Ring1 = 'Chirich Ring +1',
        Ring2 = 'Chirich Ring',
    },


    Precast = {
        Neck = 'Baetyl Pendant',
        Ear1 = 'Loquac. Earring', -- 2
        -- Ear2 = 'Etiolation Earring',
        -- Body = 'Taeon Tabard',
        Hands = { Name = 'Fanatic Gloves', Augment = { [1] = '"Conserve MP"+3', [2] = 'MP+35', [3] = '"Fast Cast"+3' } }, --3
        -- Ring1 = 'Prolix Ring',
        -- Feet = 'Carmine Greaves +1',--8
    },


    Cure = {
        -- Neck = 'Incanter\'s Torque',
        Ear1 = 'Mendi. Earring',
        Ring1 = 'Stikini Ring +1',
        Ring2 = { Name = 'Metamor. Ring +1', AugPath='A' },
        Back = 'Solemnity Cape',
        -- Legs = 'Carmine Cuisses +1',
    },

    Enhancing = {
        -- Neck = 'Incanter\'s Torque',
        Ear1 = 'Mendi. Earring',
        -- Ear2 = 'Andoaa Earring',
        Ring2 = { Name = 'Metamor. Ring +1', AugPath='A' },
    },

    Enfeebling = {
        Neck = 'Erra Pendant',
        Ring2 = { Name = 'Metamor. Ring +1', AugPath='A' },
    },
    Macc = {},

    Drain = {
        Neck = 'Erra Pendant',
        Ring2 = { Name = 'Metamor. Ring +1', AugPath='A' },
    },

    Nuke = {
        Head = 'Nyame Helm',
        Neck = 'Baetyl Pendant',
        -- Ear1 = 'Friomisi Earring',
        -- Ear2 = 'Crematio Earring',
        Body = 'Nyame Mail',
        Hands = 'Nyame Gauntlets',
        -- Ring1 = 'Shiva Ring +1',
        Ring2 = { Name = 'Metamor. Ring +1', AugPath='A' },
        Legs = 'Nyame Flanchard',
        Feet = 'Nyame Sollerets',
    },

    Preshot = {--base preshot, no flurry, 70cap, 10 from gifts (only 1200 JP needed)
        -- Ammo = 'Decimating Bullet',
        Head = 'Chass. Tricorne +2',
        Neck = 'Commodore Charm',
        Body = 'Laksa. Frac +2',
        Hands = 'Lanun Gants +2',--9
        Ring1 = 'Crepuscular Ring',--3
        Back = { Name = 'Camulus\'s Mantle', Augment = { [1] = '"Snapshot"+10', [2] = 'Mag. Evasion+36', [3] = 'INT+20', [4] = 'Evasion+20' } },
        Waist = 'Impulse Belt',--3
        -- -- Legs = 'Ikenga\'s Trousers',--8
        Legs = 'Lanun Trews +1',--6
        Feet = 'Meg. Jam. +2',--10
    },
    Preshot_FlurryI = {--with flurry I on, gives 15
        Head = 'Chass. Tricorne +2',
        Neck = 'Commodore Charm',
        Body = 'Laksa. Frac +2',
        Hands = 'Lanun Gants +2',--9
        Ring1 = 'Crepuscular Ring',--3
        Back = { Name = 'Camulus\'s Mantle', Augment = { [1] = '"Snapshot"+10', [2] = 'Mag. Evasion+36', [3] = 'INT+20', [4] = 'Evasion+20' } },
        Waist = 'Impulse Belt',--3
        Legs = 'Lanun Trews +1',--6
        Feet = 'Meg. Jam. +2',--10
    },
    Preshot_FlurryII = {--with flurry II on, gives 30
        Head = 'Chass. Tricorne +2',
        Body = 'Laksa. Frac +2',
        Hands = 'Lanun Gants +2',--9
        Ring1 = 'Crepuscular Ring',--3
        Back = { Name = 'Camulus\'s Mantle', Augment = { [1] = '"Snapshot"+10', [2] = 'Mag. Evasion+36', [3] = 'INT+20', [4] = 'Evasion+20' } },
        Waist = 'Impulse Belt',--3
        Legs = 'Lanun Trews +1',--6
        Feet = 'Meg. Jam. +2',--10    },
        -- Feet = 'Pursuer\'s Gaiters',--10  Path: D
    },
    Midshot = {
        Main = 'Lanun Knife',
        Sub = 'Nusku Shield',
        -- Ammo = 'Chrono Bullet',
        Head = 'Malignance Chapeau',
        Neck = 'Iskur Gorget',
        Ear1 = 'Telos Earring',
        Ear2 = 'Crep. Earring',
        Body = 'Malignance Tabard',
        Hands = 'Malignance Gloves',
        Ring1 = 'Dingir Ring',
        Ring2 = 'Ilabrat Ring',
        -- Back = { Name = 'Camulus\'s Mantle', Augment = { [1] = 'Rng.Acc.+20', [2] = '"Store TP"+10', [3] = 'AGI+20', [4] = 'Rng.Atk.+20' } },
        -- Waist = 'Yemaya Belt',
        Legs = 'Malignance Tights',
        Feet = 'Malignance Boots',
    },
    Midshot_Acc = {
        Ear1 = 'Telos Earring',
        Ear2 = 'Crep. Earring',
        -- Body = 'Laksa. Frac +2',
        Ring2 = 'Crepuscular Ring',
        -- Legs = 'Ikenga\'s Trousers',
    },
    TripleShot = {
        -- Ammo = 'Decimating Bullet',
        -- Head = 'Oshosi Mask +1',
        Body = 'Chasseur\'s Frac +2',
        Hands = 'Lanun Gants +2',
        -- Legs = 'Osh. Trousers +1',
        -- Feet = 'Osh. Leggings +1',
    },

    Ws_Default = {
        Head = { Name = 'Nyame Helm', AugPath='B' },
        Neck = 'Rep. Plat. Medal',
        Ear1 = 'Moonshade Earring',
        Ear2 = 'Ishvara Earring',
        Body = 'Nyame Mail',
        Hands = 'Nyame Gauntlets',
        Ring1 = 'Sroda Ring',
        Ring2 = 'Cornelia\'s Ring',
        -- Back = { Name = 'Camulus\'s Mantle', Augment = { [1] = 'Weapon skill damage +10%', [2] = 'Mag. Acc+20', [3] = 'AGI+30', [4] = 'Magic Damage +20' } },
        Waist = { Name = 'Sailfi Belt +1', AugPath='A' },
        Legs = { Name = 'Nyame Flanchard', AugPath='B' },
        Feet = 'Lanun Bottes +2',
    },
    Ws_Hybrid = {
    },
    Ws_Acc = {
    },
    WsObi = {--puts elemental obi on for leaden/wildfire under dark/fire situations
        -- Waist = 'Hachirin-no-Obi',
    },

    Savage_Default = {
        Head = { Name = 'Nyame Helm', AugPath='B' },
        Neck = 'Rep. Plat. Medal',
        Ear1 = 'Moonshade Earring',
        Ear2 = 'Ishvara Earring',
        Body = 'Nyame Mail',
        Hands = 'Nyame Gauntlets',
        Ring1 = 'Sroda Ring',
        Ring2 = 'Cornelia\'s Ring',
        -- Back = { Name = 'Camulus\'s Mantle', Augment = { [1] = 'Weapon skill damage +10%', [2] = 'Mag. Acc+20', [3] = 'AGI+30', [4] = 'Magic Damage +20' } },
        Waist = { Name = 'Sailfi Belt +1', AugPath='A' },
        Legs = { Name = 'Nyame Flanchard', AugPath='B' },
        Feet = 'Lanun Bottes +2',
    },
    Savage_Hybrid = {
        Head = { Name = 'Nyame Helm', AugPath='B' },
        Neck = 'Rep. Plat. Medal',
        Ear1 = 'Moonshade Earring',
        Ear2 = 'Ishvara Earring',
        Body = 'Nyame Mail',
        Hands = 'Nyame Gauntlets',
        Ring1 = 'Sroda Ring',
        Ring2 = 'Cornelia\'s Ring',
        -- Back = { Name = 'Camulus\'s Mantle', Augment = { [1] = 'Weapon skill damage +10%', [2] = 'Mag. Acc+20', [3] = 'AGI+30', [4] = 'Magic Damage +20' } },
        Waist = { Name = 'Sailfi Belt +1', AugPath='A' },
        Legs = { Name = 'Nyame Flanchard', AugPath='B' },
        Feet = 'Lanun Bottes +2',
    },
    Savage_Acc = {
        Head = { Name = 'Nyame Helm', AugPath='B' },
        Neck = 'Rep. Plat. Medal',
        Ear1 = 'Moonshade Earring',
        Ear2 = 'Ishvara Earring',
        Body = 'Nyame Mail',
        Hands = 'Nyame Gauntlets',
        Ring1 = 'Sroda Ring',
        Ring2 = 'Cornelia\'s Ring',
        -- Back = { Name = 'Camulus\'s Mantle', Augment = { [1] = 'Weapon skill damage +10%', [2] = 'Mag. Acc+20', [3] = 'AGI+30', [4] = 'Magic Damage +20' } },
        Waist = { Name = 'Sailfi Belt +1', AugPath='A' },
        Legs = { Name = 'Nyame Flanchard', AugPath='B' },
        Feet = 'Lanun Bottes +2',
    },

    Evisceration_Default = {
        Main = 'Tauret',
        Sub = 'Gleti\'s Knife',
        -- Head = 'Adhemar Bonnet +1',
        Neck = 'Fotia Gorget',
        -- Ear1 = 'Odr Earring',
        -- Ear2 = 'Mache Earring +1',
        -- -- Body = 'Mummu Jacket +2',
        -- Hands = 'Adhemar Wrist. +1',
        Ring1 = 'Ilabrat Ring',
        -- Ring2 = 'Begrudging Ring',
        Waist = 'Fotia Belt',
        -- -- Legs = 'Mummu Kecks +2',
        -- -- Feet = 'Mummu Gamash. +2',
    },
    Evisceration_Hybrid = {
    },
    Evisceration_Acc = {
        -- Head = 'Blistering Sallet +1',
    },

    Aedge_Default = {
        Ammo = 'Animikii Bullet',
        Head = 'Nyame Helm',
        Neck = 'Baetyl Pendant',
        -- Ear1 = 'Friomisi Earring',
        -- Ear2 = 'Crematio Earring',
        -- Body = 'Laksa. Frac +2',
        Hands = 'Carmine Fin. Ga. +1',
        Ring1 = 'Dingir Ring',
        -- Ring2 = 'Karieyh Ring +1',
        -- Back = { Name = 'Camulus\'s Mantle', Augment = { [1] = 'Weapon skill damage +10%', [2] = 'Mag. Acc+20', [3] = 'AGI+30', [4] = 'Magic Damage +20' } },
        Waist = 'Orpheus\'s Sash',
        Legs = 'Nyame Flanchard',
        Feet = 'Lanun Bottes +2',
    },
    Aedge_Hybrid = {
    },
    Aedge_Acc = {
    },

    Laststand_Default = {
        Range = 'Holliday',
        Head = 'Lanun Tricorne +1',
        Neck = 'Fotia Gorget',
        Ear1 = 'Ishvara Earring',
        Ear2 = 'Moonshade Earring',
        Body = 'Meg. Cuirie +2',
        Hands = 'Chasseur\'s Gants +2',
        Ring1 = 'Dingir Ring',
        Ring2 = 'Cornelia\'s Ring',
        -- Back = { Name = 'Camulus\'s Mantle', Augment = { [1] = 'Weapon skill damage +10%', [2] = 'Mag. Acc+20', [3] = 'AGI+30', [4] = 'Magic Damage +20' } },
        Waist = 'Fotia Belt',
        Legs = 'Nyame Flanchard',
        Feet = 'Lanun Bottes +2',
    },
    Laststand_Hybrid = {
    },
    Laststand_Acc = {
    },

    Wildfire_Default = {
        -- Ammo = 'Living Bullet',
        -- Head = 'Adhemar Bonnet +1',
        -- Neck = 'Comm. Charm +1',
        -- Ear1 = 'Friomisi Earring',
        -- Ear2 = 'Crematio Earring',
        Body = 'Lanun Frac +1',
        Hands = 'Carmine Fin. Ga. +1',
        Ring1 = 'Dingir Ring',
        -- Ring2 = 'Karieyh Ring +1',
        -- Back = { Name = 'Camulus\'s Mantle', Augment = { [1] = 'Weapon skill damage +10%', [2] = 'Mag. Acc+20', [3] = 'AGI+30', [4] = 'Magic Damage +20' } },
        Waist = 'Orpheus\'s Sash',
        Legs = 'Nyame Flanchard',
        -- Feet = 'Lanun Bottes +3',
    },
    Wildfire_Hybrid = {
    },
    Wildfire_Acc = {
        -- Ear2 = 'Digni. Earring',
    },

    Leaden_Default = {
        -- Range = 'Holliday',
        -- Ammo = 'Living Bullet',
        -- Head = 'Pixie Hairpin +1',
        Neck = 'Comm. Charm',
        -- Ear1 = 'Friomisi Earring',
        Ear2 = 'Moonshade Earring',
        Body = 'Lanun Frac +2',
        Hands = 'Carmine Fin. Ga. +1',
        Ring1 = 'Dingir Ring',
        Ring2 = 'Regal Ring',
        -- Back = { Name = 'Camulus\'s Mantle', Augment = { [1] = 'Weapon skill damage +10%', [2] = 'Mag. Acc+20', [3] = 'AGI+30', [4] = 'Magic Damage +20' } },
        Waist = 'Orpheus\'s Sash',
        Legs = 'Nyame Flanchard',
        Feet = 'Lanun Bottes +2',
    },
    Leaden_Hybrid = {
    },
    Leaden_Acc = {
        -- Ear2 = 'Digni. Earring',
        Waist = 'Eschan Stone',
    },

    QD = {
        Ammo = 'Animikii Bullet',
        Head = 'Nyame Helm', -- Need path C
        Neck = 'Sanctity Necklace',
        -- Ear1 = 'Friomisi Earring',
        -- Ear2 = 'Crematio Earring',
        Body = 'Lanun Frac +1',
        Hands = 'Carmine Fin. Ga. +1',
        Ring1 = 'Dingir Ring',
        Ring2 = 'Metamor. Ring +1',
        -- Back = { Name = 'Camulus\'s Mantle', Augment = { [1] = 'Weapon skill damage +10%', [2] = 'Mag. Acc+20', [3] = 'AGI+30', [4] = 'Magic Damage +20' } },
        Waist = 'Eschan Stone',
        Legs = 'Nyame Flanchard',
        Feet = 'Chass. Bottes +2',
    },
    QD_Acc = {--with AF 2/3 and regal is better
        Ammo = 'Animikii Bullet',
        Head = 'Malignance Chapeau',
        Neck = 'Sanctity Necklace',
        Ear2 = 'Chas. Earring +1',
        Body = 'Malignance Tabard',
        Hands = 'Malignance Gloves',
        Ring1 = 'Crepuscular Ring',
        Ring2 = 'Metamor. Ring +1',
        Legs = 'Nyame Flanchard',
        Feet = 'Laksa. Bottes +2',
    },
    Rolls = { -- it will put on ur DT gear set first then layer this set on for phantom roll (not dbl up), use /dt if you think you need to lock dt set while rolling
        Main = 'Lanun Knife',
        Range = 'Compensator',
        Head = 'Lanun Tricorne +1',
        Neck = 'Regal Necklace',
        Hands = 'Chasseur\'s Gants +2',
        -- Legs = 'Desultor Tassets',
        Back = { Name = 'Camulus\'s Mantle', Augment = { [1] = '"Snapshot"+10', [2] = 'Mag. Evasion+36', [3] = 'INT+20', [4] = 'Evasion+20' } },
    },
    Fold = {Hands = 'Lanun Gants +2'},
    WildCard = {Feet = 'Lanun Bottes +2'},
    RandomDeal = {Body = 'Lanun Frac +1'},
    SnakeEye = {Legs = 'Lanun Trews +1'},
    TH = {
        Ammo = 'Per. Lucky Egg',
        Head = 'Wh. Rarab Cap +1',
		-- Waist = 'Chaac Belt',
	},
    Movement = {
        -- Legs = 'Carmine Cuisses +1',
        Ring1 = 'Shneddick Ring',
	},
    ['test'] = {
        Main = 'Naegling',
        Sub = 'Nusku Shield',
        Range = 'Compensator',
        Head = 'Malignance Chapeau',
        Neck = { Name = 'Loricate Torque +1', AugPath='A' },
        Ear1 = 'Eabani Earring',
        Body = 'Chasseur\'s Frac +2',
        Hands = 'Malignance Gloves',
        Ring1 = 'Stikini Ring +1',
        Ring2 = 'Chirich Ring +1',
        Back = { Name = 'Camulus\'s Mantle', Augment = { [1] = '"Snapshot"+10', [2] = 'Mag. Evasion+36', [3] = 'INT+20', [4] = 'Evasion+20' } },
        Waist = 'Flume Belt',
        Legs = 'Malignance Tights',
        Feet = 'Malignance Boots',
    },
};
profile.Sets = sets;

profile.Packer = {
    -- {Name = 'Decimating Bullet', Quantity = 'all'},
    -- {Name = 'Dec. Bul. Pouch', Quantity = 'all'},
    {Name = 'Brz. Bull. Pouch', Quantity = 'all'},
    {Name = 'Trump Card', Quantity = 'all'},
    {Name = 'Trump Card Case', Quantity = 'all'},
    Main = 'Molybdosis',
};

profile.OnLoad = function()
	gSettings.AllowAddSet = true;
    gcinclude.Initialize();

    AshitaCore:GetChatManager():QueueCommand(1, '/macro book 10');
    AshitaCore:GetChatManager():QueueCommand(1, '/macro set 10');
    (function() AshitaCore:GetChatManager():QueueCommand(-1, '/lockstyleset 20') end):once(5);


    gcinclude.settings.RefreshGearMPP = 50;
    gcinclude.CORmsg = false; -- set this to false if you do not want to see lucky/unlucky # messages, can also do /cormsg in game to change on the fly
end

profile.OnUnload = function()
    gcinclude.Unload();
end

profile.HandleCommand = function(args)
    gcinclude.HandleCommands(args);
end

profile.HandleDefault = function()
    gFunc.EquipSet(sets.Idle);
    if gcdisplay.GetToggle('TPgun') == true then
        gFunc.EquipSet(sets.Idle_TPgun);
    end

	local player = gData.GetPlayer();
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

    if (ability.Name:contains('Roll')) then
        gFunc.EquipSet(sets.Dt);
        gFunc.EquipSet(sets.Rolls);
        gcinclude.DoCORmsg(ability.Name);
    elseif (ability.Name == 'Wild Card') then gFunc.EquipSet(sets.WildCard);
    elseif (ability.Name == 'Fold') then gFunc.EquipSet(sets.Fold);
    elseif (ability.Name == 'Random Deal') then gFunc.EquipSet(sets.RandomDeal);
    elseif (ability.Name == 'Snake Eye') then gFunc.EquipSet(sets.SnakeEye);
    elseif (ability.Name:contains('Shot')) and (ability.Name ~= 'Triple Shot') then
        gFunc.EquipSet(sets.QD);
        if (gcdisplay.GetCycle('Melee') == 'Acc') or (ability.Name == 'Dark Shot') or (ability.Name == 'Light Shot') then
            gFunc.EquipSet(sets.QD_Acc);
        end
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

    gcinclude.CheckCancels();
end

profile.HandleMidcast = function()
    local weather = gData.GetEnvironment();
    local spell = gData.GetAction();
    local target = gData.GetActionTarget();

    if (spell.Skill == 'Enhancing Magic') then
        gFunc.EquipSet(sets.Enhancing);
    elseif (spell.Skill == 'Healing Magic') then
        gFunc.EquipSet(sets.Cure);
    elseif (spell.Skill == 'Elemental Magic') then
        gFunc.EquipSet(sets.Nuke);
        if (spell.Element == weather.WeatherElement) or (spell.Element == weather.DayElement) then
            gFunc.Equip('Waist', 'Hachirin-no-Obi');
        end
    elseif (spell.Skill == 'Enfeebling Magic') then
        gFunc.EquipSet(sets.Enfeebling);
    elseif (spell.Skill == 'Dark Magic') then
        gFunc.EquipSet(sets.Macc);
        if (string.contains(spell.Name, 'Aspir') or string.contains(spell.Name, 'Drain')) then
            gFunc.EquipSet(sets.Drain);
        end
    end
	if (gcdisplay.GetToggle('TH') == true) then gFunc.EquipSet(sets.TH) end
end

profile.HandlePreshot = function()
    local flurryI = gData.GetBuffCount(265);
    local flurryII = gData.GetBuffCount(581);

    gFunc.EquipSet(sets.Preshot);

    if flurryII > 0 then
        gFunc.EquipSet(sets.Preshot_FlurryII);
    elseif flurryI > 0 then
        gFunc.EquipSet(sets.Preshot_FlurryI);
    end
end

profile.HandleMidshot = function()
    local triple = gData.GetBuffCount('Triple Shot');
    gFunc.EquipSet(sets.Midshot);

    if triple > 0 then
        gFunc.EquipSet(sets.TripleShot);
    end

    if (gcdisplay.GetCycle('MeleeSet') == 'Acc') then
        gFunc.EquipSet(sets.Midshot_Acc);
    end
	if (gcdisplay.GetToggle('TH') == true) then gFunc.EquipSet(sets.TH) end
end

profile.HandleWeaponskill = function()
    local canWS = gcinclude.CheckWsBailout();
    if (canWS == false) then gFunc.CancelAction() return;
    else
        local ws = gData.GetAction();
        local weather = gData.GetEnvironment();

        gFunc.EquipSet(sets.Ws_Default)
        if (gcdisplay.GetCycle('MeleeSet') ~= 'Default') then
        gFunc.EquipSet('Ws_' .. gcdisplay.GetCycle('MeleeSet')) end

        if string.match(ws.Name, 'Savage Blade') then
            gFunc.EquipSet(sets.Savage_Default)
            if (gcdisplay.GetCycle('MeleeSet') ~= 'Default') then
            gFunc.EquipSet('Savage_' .. gcdisplay.GetCycle('MeleeSet')); end
        elseif string.match(ws.Name, 'Evisceration') then
            gFunc.EquipSet(sets.Evisceration_Default)
            if (gcdisplay.GetCycle('MeleeSet') ~= 'Default') then
            gFunc.EquipSet('Evisceration_' .. gcdisplay.GetCycle('MeleeSet')); end
        elseif string.match(ws.Name, 'Aeolian Edge') then
            gFunc.EquipSet(sets.Aedge_Default)
            if (gcdisplay.GetCycle('MeleeSet') ~= 'Default') then
            gFunc.EquipSet('Aedge_' .. gcdisplay.GetCycle('MeleeSet')); end
             if (gcdisplay.GetCycle('MeleeSet') == 'Default') then gcinclude.DoMoonshade() end;
        elseif string.match(ws.Name, 'Last Stand') then
            gFunc.EquipSet(sets.Laststand_Default)
            if (gcdisplay.GetCycle('MeleeSet') ~= 'Default') then
            gFunc.EquipSet('Laststand_' .. gcdisplay.GetCycle('MeleeSet')); end
        elseif string.match(ws.Name, 'Wildfire') then
            gFunc.EquipSet(sets.Wildfire_Default)
            if (gcdisplay.GetCycle('MeleeSet') ~= 'Default') then
            gFunc.EquipSet('Wildfire_' .. gcdisplay.GetCycle('MeleeSet')); end
            if (weather.DayElement == 'Fire' or weather.RawWeatherElement == 'Fire') then gFunc.EquipSet(sets.WsObi) end
        elseif string.match(ws.Name, 'Leaden Salute') then
            gFunc.EquipSet(sets.Leaden_Default)
            if (gcdisplay.GetCycle('MeleeSet') ~= 'Default') then
            gFunc.EquipSet('Leaden_' .. gcdisplay.GetCycle('MeleeSet')); end
            if (gcdisplay.GetCycle('MeleeSet') == 'Default') then gcinclude.DoMoonshade() end;
            if (weather.DayElement == 'Dark' or weather.RawWeatherElement == 'Dark') then gFunc.EquipSet(sets.WsObi) end
        end
    end
end

return profile;
