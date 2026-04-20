local profile = {};
gcinclude = gFunc.LoadFile('common\\gcinclude.lua');

local sets = {
    Idle = {
        Ammo = 'Yamarang',
        Head = 'Malignance Chapeau',
        Neck = 'Loricate Torque +1',
        -- Ear1 = 'Etiolation Earring',
        Ear2 = 'Eabani Earring',
        -- Body = 'Gleti\'s Cuirass',
        Hands = 'Malignance Gloves',
        -- Ring1 = 'Karieyh Ring +1',
        Ring2 = 'Murky Ring',
        Back = 'Solemnity Cape',
        Waist = 'Gishdubar Sash',
        -- Legs = 'Gleti\'s Breeches',
        -- Feet = 'Gleti\'s Boots',
    },
    Resting = {},
    Idle_Regen = {
        -- Neck = 'Bathy Choker +1',
        Ear1 = 'Infused Earring',
        Ring2 = 'Chirich Ring +1',
        -- Feet = 'Turms Leggings',
    },
    Idle_Refresh = {},
    Town = {
        Main = 'Twashtar',
        Sub = 'Centovente',
        Head = 'Maxixi Tiara +3',
        Neck = 'Sanctity Necklace',
        Ear1 = 'Sherida Earring',
        Ear2 = 'Eabani Earring',
        Body = 'Maxixi Casaque +3',
        Hands = 'Maxixi Bangles +4',
        Ring1 = 'Shneddick Ring',
        Ring2 = 'Murky Ring',
        Legs = 'Maxixi Tights +3',
        Feet = 'Maxixi Toe Shoes +3',
    },

    Dt = {
        Ammo = 'Staunch Tathlum',
        Head = 'Nyame Helm',
        Neck = { Name = 'Loricate Torque +1', AugPath='A' },
        Ear1 = { Name = 'Odnowa Earring +1', AugPath='A' },
        -- Ear2 = 'Etiolation Earring',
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
        -- Ammo = { Name = 'Coiste Bodhar', AugPath='A' },
        Ammo = 'Yamarang',
        Head = 'Maculele Tiara +3',
        Neck = 'Anu Torque',
        Ear1 = 'Sherida Earring',
        Ear2 = 'Dedition Earring',
        Body = 'Malignance Tabard',
        Hands = 'Malignance Gloves',
        Ring1 = 'Epona\'s Ring',
        Ring2 = 'Gere Ring',
        Back = { Name = 'Senuna\'s Mantle', Augment = { [1] = '"Dbl.Atk."+10', [2] = 'Phys. dmg. taken -10%', [3] = 'Accuracy+20', [4] = 'Attack+20', [5] = 'DEX+20' } },
        Waist = 'Windbuffet Belt +1',
        Legs = 'Malignance Tights',
        Feet = 'Macu. Toe Sh. +3',
    },
    Tp_Hybrid = {
        Ammo = { Name = 'Coiste Bodhar', AugPath='A' },
        Head = 'Malignance Chapeau',
        Neck = 'Anu Torque',
        Ear1 = 'Sherida Earring',
        Ear2 = 'Dedition Earring',
        Body = 'Malignance Tabard',
        Hands = 'Malignance Gloves',
        Ring1 = 'Chirich Ring +1',
        Ring2 = 'Epona\'s Ring',
        Back = { Name = 'Senuna\'s Mantle', Augment = { [1] = '"Dbl.Atk."+10', [2] = 'Phys. dmg. taken -10%', [3] = 'Accuracy+20', [4] = 'Attack+20', [5] = 'DEX+20' } },
        Waist = 'Windbuffet Belt +1',
        Legs = 'Malignance Tights',
        Feet = 'Malignance Boots',
    },
    Tp_Acc = {
        Ammo = 'Yamarang',
        Head = 'Malignance Chapeau',
        Neck = 'Sanctity Necklace',
        -- Ear1 = 'Mache Earring +1',
        Ear2 = 'Telos Earring',
        Body = 'Malignance Tabard',
        Hands = 'Malignance Gloves',
        Ring1 = 'Chirich Ring',
        Ring2 = 'Chirich Ring +1',
        Back = { Name = 'Senuna\'s Mantle', Augment = { [1] = '"Dbl.Atk."+10', [2] = 'Phys. dmg. taken -10%', [3] = 'Accuracy+20', [4] = 'Attack+20', [5] = 'DEX+20' } },
        -- Legs = 'Gleti\'s Breeches',
        -- Feet = 'Gleti\'s Boots',
    },


    Precast = {
        Ammo = 'Staunch Tathlum',
        Neck = 'Baetyl Pendant',
        Ear1 = 'Loquac. Earring',
        -- Ear2 = 'Etiolation Earring',
        -- Hands = 'Leyline Gloves',
        -- Ring2 = 'Prolix Ring',
    },

    Preshot = {
    },
    Midshot = {
        Ear1 = 'Telos Earring',
        Ear2 = 'Crep. Earring',
    },

    Ws_Default = {
        Ammo = { Name = 'Coiste Bodhar', AugPath='A' },
        Head = 'Mummu Bonnet +2',
        Neck = 'Etoile Gorget +1',
        Ear1 = 'Sherida Earring',
        Ear2 = 'Moonshade Earring',
        Body = 'Meg. Cuirie +2',
        Hands = 'Mummu Wrists +2',
        Ring1 = 'Mummu Ring',
        Ring2 = 'Cornelia\'s Ring',
        Back = 'Senuna\'s Mantle',
        Waist = { Name = 'Sailfi Belt +1', AugPath='A' },
        Legs = 'Mummu Kecks +2',
        Feet = 'Mummu Gamash. +2',
    },
    Ws_Hybrid = {
    },
    Ws_Acc = {
    },

    Weap_default = {
        Main = 'Twashtar',
        Sub = 'Centovente',
    },

    Weap_TP = {
        Main = 'Tauret',
        Sub = 'Centovente',
    },

    Evis_Default = {
        Ammo = { Name = 'Coiste Bodhar', AugPath='A' },
        Head = 'Blistering Sallet +1',
        Neck = 'Fotia Gorget',
        Ear1 = 'Odr Earring',
        Ear2 = 'Moonshade Earring',
        Body = 'Gleti\'s Cuirass',
        Hands = 'Mummu Wrists +2',
        Ring1 = 'Gere Ring',
        Ring2 = 'Cornelia\'s Ring',
        Back = { Name = 'Senuna\'s Mantle', Augment = { [1] = 'Phys. dmg. taken -10%', [2] = 'Accuracy+20', [3] = 'Crit.hit rate+10', [4] = 'Attack+20', [5] = 'DEX+30' } },
        Waist = 'Fotia Belt',
        Legs = 'Mummu Kecks +2',
        Feet = 'Mummu Gamash. +2',
    },
    Evis_Hybrid = {
        Ammo = { Name = 'Coiste Bodhar', AugPath='A' },
        Head = 'Blistering Sallet +1',
        Neck = 'Fotia Gorget',
        Ear1 = 'Odr Earring',
        Ear2 = 'Moonshade Earring',
        Body = 'Gleti\'s Cuirass',
        Hands = 'Mummu Wrists +2',
        Ring1 = 'Gere Ring',
        Ring2 = 'Cornelia\'s Ring',
        Back = { Name = 'Senuna\'s Mantle', Augment = { [1] = 'Phys. dmg. taken -10%', [2] = 'Accuracy+20', [3] = 'Crit.hit rate+10', [4] = 'Attack+20', [5] = 'DEX+30' } },
        Waist = 'Fotia Belt',
        Legs = 'Mummu Kecks +2',
        Feet = 'Mummu Gamash. +2',
    },
    Evis_Acc = {

    },

    Rudra_Default = {
        Ammo = 'Oshasha\'s Treatise',
        Head = 'Maculele Tiara +3',
        Neck = 'Etoile Gorget +1',
        Ear1 = 'Domin. Earring +1',
        Ear2 = 'Moonshade Earring',
        Body = 'Macu. Casaque +3',
        Hands = 'Maxixi Bangles +4',
        Ring1 = 'Regal Ring',
        Ring2 = 'Cornelia\'s Ring',
        Back = { Name = 'Senuna\'s Mantle', Augment = { [1] = 'Phys. dmg. taken -10%', [2] = 'Accuracy+20', [3] = 'Weapon skill damage +10%', [4] = 'Attack+20', [5] = 'DEX+30' } },
        Waist = 'Kentarch Belt +1',
        Legs = 'Horos Tights +4',
        Feet = { Name = 'Nyame Sollerets', AugPath='B' },
    },
    Rudra_Hybrid = {
        Ammo = 'Oshasha\'s Treatise',
        Head = 'Maculele Tiara +3',
        Neck = 'Etoile Gorget +1',
        Ear1 = 'Domin. Earring +1',
        Ear2 = 'Moonshade Earring',
        Body = 'Macu. Casaque +3',
        Hands = 'Maxixi Bangles +4',
        Ring1 = 'Regal Ring',
        Ring2 = 'Cornelia\'s Ring',
        Back = { Name = 'Senuna\'s Mantle', Augment = { [1] = 'Phys. dmg. taken -10%', [2] = 'Accuracy+20', [3] = 'Weapon skill damage +10%', [4] = 'Attack+20', [5] = 'DEX+30' } },
        Waist = 'Kentarch Belt +1',
        Legs = 'Horos Tights +4',
        Feet = { Name = 'Nyame Sollerets', AugPath='B' },
    },
    Rudra_Acc = {
        Ammo = 'Oshasha\'s Treatise',
        Head = 'Maculele Tiara +3',
        Neck = 'Etoile Gorget +1',
        Ear1 = 'Domin. Earring +1',
        Ear2 = 'Moonshade Earring',
        Body = 'Macu. Casaque +3',
        Hands = 'Maxixi Bangles +4',
        Ring1 = 'Regal Ring',
        Ring2 = 'Cornelia\'s Ring',
        Back = { Name = 'Senuna\'s Mantle', Augment = { [1] = 'Phys. dmg. taken -10%', [2] = 'Accuracy+20', [3] = 'Weapon skill damage +10%', [4] = 'Attack+20', [5] = 'DEX+30' } },
        Waist = 'Kentarch Belt +1',
        Legs = 'Horos Tights +4',
        Feet = { Name = 'Nyame Sollerets', AugPath='B' },
    },

    Pyrrhic_Default = {
        Ammo = 'Coiste Bodhar',
        -- Head = 'Adhemar Bonnet +1',
        Neck = 'Fotia Gorget',
        -- Body = 'Herculean Vest',
        -- Hands = 'Adhemar Wrist. +1',
        Ring1 = 'Gere Ring',
        Ring2 = 'Epona\'s Ring',
        Waist = 'Fotia Belt',
        -- Legs = 'Samnuha Tights',
        -- Feet = { Name = 'Herculean Boots', Augment = { [1] = 'Accuracy+20', [2] = 'Attack+6', [3] = 'AGI+1', [4] = '"Triple Atk."+3' } },
    },
    Pyrrhic_Hybrid = {
    },
    Pyrrhic_Acc = {

    },

    Aedge_Default = {
        Ammo = 'Pemphredo Tathlum',
        Head = 'Nyame Helm',
        Neck = 'Baetyl Pendant',
        -- Ear1 = 'Friomisi Earring',
        Ear2 = 'Moonshade Earring',
        Body = 'Nyame Mail',
        Hands = 'Nyame Gauntlets',
        -- Ring1 = 'Shiva Ring +1',
        Ring2 = 'Dingir Ring',
        Waist = 'Orpheus\'s Sash',
        Legs = 'Nyame Flanchard',
        Feet = 'Nyame Sollerets',
    },
    Aedge_Hybrid = {},
    Aedge_Acc = {},

    Samba = {
        Head = 'Maxixi Tiara +3',
        Back = 'Senuna\'s Mantle',
    },

    Jig = {
        Legs = 'Horos Tights +4',
        Feet = 'Maxixi Toe Shoes +3',
    },

    No_Foot_Rise = {
        Body = 'Horos Casaque +3',
    },

    Waltz = {
        Ammo = 'Yamarang',
        Head = 'Anwig Salade',
        Neck = 'Etoile Gorget +1',
        Body = 'Maxixi Casaque +3',
        Feet = 'Maxixi Toe Shoes +3',
    },

    Step = {
        Head = 'Maxixi Tiara +3',
        Neck = 'Etoile Gorget +1',
        Body = 'Maxixi Casaque +3',
        Hands = 'Maxixi Bangles +4',
        Ring1 = 'Regal Ring',
        Ring2 = 'Chirich Ring +1',
        Back = 'Senuna\'s Mantle',
        Legs = 'Maxixi Tights +3',
        Feet = 'Horos T. Shoes +2',

    },
    Violent_Flourish = {
        Head = 'Mummu Bonnet +2',
        Neck = 'Etoile Gorget +1',
        Body = 'Horos Casaque +3',
        Hands = 'Mummu Wrists +2',
        Ring2 = 'Stikini Ring +1',
        Back = 'Senuna\'s Mantle',
        Waist = 'Eschan Stone',
        Legs = 'Horos Tights +4',
        Feet = 'Mummu Gamash. +2',
    },
    Reverse_Flourish = {
        Hands = 'Macu. Bangles +3',
        -- Back = 'Toetapper Mantle',
    },
    Climactic = {-- on JA and while buff is active
        Head = 'Maculele Tiara +3',
    },
    Striking = {-- on JA and while buff is active
        Body = 'Macu. Casaque +3',
    },

    Trance = {
        Head = 'Horos Tiara +3',
    },

    TH = {
        Ammo = 'Per. Lucky Egg',
        -- Head = 'Wh. Rarab Cap +1',
		Waist = 'Chaac Belt',
        Feet = { Name = 'Herculean Boots', Augment = { [1] = 'Potency of "Cure" effect received+5%', [2] = 'Mag. Acc.+19', [3] = 'Accuracy+21', [4] = '"Mag. Atk. Bns."+19', [5] = '"Treasure Hunter"+2' } },
	},
    Movement = {
        -- Feet = 'Herald\'s Gaiters',
        Ring1 = 'Shneddick Ring',
	},
    ['test'] = {
        Main = { Name = 'Twashtar', AugPath='A' },
        Sub = { Name = 'Centovente', AugTrial=3201 },
        Ammo = 'Per. Lucky Egg',
        Head = 'Malignance Chapeau',
        Neck = { Name = 'Loricate Torque +1', AugPath='A' },
        Ear1 = 'Sherida Earring',
        Ear2 = 'Eabani Earring',
        Body = { Name = 'Herculean Vest', Augment = { [1] = '"Mag. Atk. Bns."+17', [2] = '"Treasure Hunter"+2', [3] = 'Accuracy+3', [4] = 'Mag. Acc.+17', [5] = 'Attack+12', [6] = 'MND+13' } },
        Hands = { Name = 'Herculean Gloves', Augment = { [1] = 'Accuracy+14', [2] = '"Treasure Hunter"+1', [3] = 'Attack+38', [4] = '"Cure" potency +2%' } },
        Ring1 = 'Shneddick Ring',
        Ring2 = 'Murky Ring',
        Back = 'Solemnity Cape',
        Waist = 'Gishdubar Sash',
        Legs = { Name = 'Herculean Trousers', Augment = { [1] = 'Mag. crit. hit dmg. +1%', [2] = '"Treasure Hunter"+2', [3] = 'Crit. hit damage +2%' } },
        Feet = 'Maxixi Toe Shoes +3',
    },

};
profile.Sets = sets;

profile.Packer = {
    --{Name = 'Chonofuda', Quantity = 'all'},
};

profile.OnLoad = function()
	gSettings.AllowAddSet = true;
    gcinclude.Initialize();

    AshitaCore:GetChatManager():QueueCommand(1, '/macro book 3');
    AshitaCore:GetChatManager():QueueCommand(1, '/macro set 7');
    (function() AshitaCore:GetChatManager():QueueCommand(-1, '/lockstyleset 18') end):once(5);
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
    local climactic = gData.GetBuffCount('Climactic Flourish');

    if (player.Status == 'Engaged') then
        gFunc.EquipSet(sets.Tp_Default);
        if (gcdisplay.GetCycle('Weapon') ~= 'Default') then
            gFunc.EquipSet('Weap_'..gcdisplay.GetCycle('Weapon'));
        end
        if (gcdisplay.GetCycle('MeleeSet') ~= 'Default') then
            gFunc.EquipSet('Tp_' .. gcdisplay.GetCycle('MeleeSet')) end
		if (gcdisplay.GetToggle('TH') == true) then gFunc.EquipSet(sets.TH) end
    elseif (player.Status == 'Resting') then
        gFunc.EquipSet(sets.Resting);
    elseif (player.IsMoving == true) then
		gFunc.EquipSet(sets.Movement);
    end

    gcinclude.CheckDefault ();
    if climactic > 0 then gFunc.EquipSet(sets.Climactic); end
    if (gcdisplay.GetToggle('DTset') == true) then gFunc.EquipSet(sets.Dt) end;
    if (gcdisplay.GetToggle('Kite') == true) then gFunc.EquipSet(sets.Movement) end;
end

profile.HandleAbility = function()
    local ability = gData.GetAction();

    if string.match(ability.Name, 'Provoke') then gFunc.EquipSet(sets.Enmity);
    elseif string.contains(ability.Name, 'Climactic') then gFunc.EquipSet(sets.Climactic);
    elseif string.contains(ability.Name, 'Samba') then gFunc.EquipSet(sets.Samba);
    elseif string.contains(ability.Name, 'Trance') then gFunc.EquipSet(sets.Trance);
    elseif string.contains(ability.Name, 'Step') then gFunc.EquipSet(sets.Step);
    elseif string.contains(ability.Name, 'Waltz') then gFunc.EquipSet(sets.Waltz)
    elseif string.contains(ability.Name, 'Jig') then gFunc.EquipSet(sets.Jig);
    elseif string.contains(ability.Name, 'No Foot Rise') then gFunc.EquipSet(sets.No_Foot_Rise);
    elseif ability.Name == 'Violent Flourish' then gFunc.EquipSet(sets.Violent_Flourish)
    elseif ability.Name == 'Reverse Flourish' then gFunc.EquipSet(sets.Reverse_Flourish)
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
    local spell = gData.GetAction();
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
    elseif (gcdisplay.GetToggle('PROC') == true) then
        gFunc.EquipSet(sets.Ws_Proc);
    else
        local ws = gData.GetAction();
        local climactic = gData.GetBuffCount('Climactic Flourish');
        local striking = gData.GetBuffCount('Striking Flourish');

        gFunc.EquipSet(sets.Ws_Default)
        if (gcdisplay.GetCycle('MeleeSet') ~= 'Default') then
        gFunc.EquipSet('Ws_' .. gcdisplay.GetCycle('MeleeSet')) end

	    if string.match(ws.Name, 'Aeolian Edge') then
            gFunc.EquipSet(sets.Aedge_Default)
            if (gcdisplay.GetCycle('MeleeSet') ~= 'Default') then
            gFunc.EquipSet('Aedge_' .. gcdisplay.GetCycle('MeleeSet')); end
        elseif string.match(ws.Name, 'Evisceration') then
            gFunc.EquipSet(sets.Evis_Default)
            if (gcdisplay.GetCycle('MeleeSet') ~= 'Default') then
            gFunc.EquipSet('Evis_' .. gcdisplay.GetCycle('MeleeSet')); end
            if striking > 0 then gFunc.EquipSet(sets.Striking); end
        elseif string.match(ws.Name, 'Rudra\'s Storm') then
            gFunc.EquipSet(sets.Rudra_Default)
            if (gcdisplay.GetCycle('MeleeSet') ~= 'Default') then
            gFunc.EquipSet('Rudra_' .. gcdisplay.GetCycle('MeleeSet')); end
            if climactic > 0 then gFunc.EquipSet(sets.Climactic); end
        elseif string.match(ws.Name, 'Pyrrhic Kleos') then
            gFunc.EquipSet(sets.Pyrrhic_Default)
            if (gcdisplay.GetCycle('MeleeSet') ~= 'Default') then
            gFunc.EquipSet('Pyrrhic_' .. gcdisplay.GetCycle('MeleeSet')); end
            if striking > 0 then gFunc.EquipSet(sets.Striking); end
        end
    end
end

return profile;
