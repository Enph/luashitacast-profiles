local profile = {};
gcinclude = gFunc.LoadFile('common\\gcinclude.lua');


local sets = {
    Idle = {
        Head = 'Malignance Chapeau',
        -- Neck = 'Bathy Choker +1',
        Ear1 = 'Eabani Earring',
        -- Ear2 = 'Etiolation Earring',
        -- Body = 'Gleti\'s Cuirass',
        Hands = 'Malignance Gloves',
        -- Ring1 = 'Moonbeam Ring',
        Ring2 = 'Chirich Ring +1',
        Back = 'Solemnity Cape',
        Waist = 'Flume Belt',
        -- Legs = 'Gleti\'s Breeches',
        -- Feet = 'Gleti\'s Boots',
    },
    Resting = {},
    Idle_Regen = {
        -- Head = 'Meghanada Visor +2',
        -- Neck = 'Bathy Choker +1',
        Ear1 = 'Infused Earring',
        Hands = 'Meg. Gloves +2',
        Ring2 = 'Chirich Ring +1',
        -- Feet = 'Meg. Jam. +2',
    },
    Idle_Refresh = {},
    Town = {
        -- Main = 'Tauret',
        -- Sub = 'Shijo',
        Ammo = 'Coiste Bodhar',
    },

    Dt = {
        Head = 'Nyame Helm',
        -- Neck ='Bathy Choker +1',
        Ear1 = 'Odnowa Earring +1',
        -- Ear2 = 'Etiolation Earring',
        Body = 'Nyame Mail',
        Hands = 'Nyame Gauntlets',
        -- Ring1 = 'Moonbeam Ring',
        Ring2 = 'Gelatinous Ring +1',
        Back = 'Toutatis\'s Cape',
        Waist = 'Sailfi Belt +1',
        Legs = 'Nyame Flanchard',
        Feet = 'Nyame Sollerets',
    },

    Tp_Default = {
        Range = 'Ullr',
        Head = 'Malignance Chapeau',
        Neck = 'Anu Torque',
        Ear1 = 'Sherida Earring',
        Ear2 = 'Suppanomimi',
        Body = 'Malignance Tabard',
        Hands = 'Malignance Gloves',
        Ring1 = 'Chirich Ring +1',
        Ring2 = 'Epona\'s Ring',
        Back = 'Toutatis\'s Cape',
        Waist = 'Windbuffet Belt +1',
        Legs = 'Malignance Tights',
        Feet = 'Malignance Boots',
    },
    Tp_Hybrid = {
        Head = 'Malignance Chapeau',
        -- Body = 'Gleti\'s Cuirass',
        Hands = 'Malignance Gloves',
        -- Legs = 'Gleti\'s Breeches',
        -- Feet = 'Gleti\'s Boots',
    },
    Tp_Acc = {
        Head = 'Malignance Chapeau',
        Neck = 'Sanctity Necklace',
        -- Ear1 = 'Mache Earring +1',
        -- Body = 'Gleti\'s Cuirass',
        Hands = 'Malignance Gloves',
        -- Ring1 = 'Cacoethic Ring +1',
        Ring2 = 'Chirich Ring +1',
        -- Legs = 'Gleti\'s Breeches',
        -- Feet = 'Gleti\'s Boots',
    },


    Precast = {
        -- Head = 'Haruspex Hat',
        -- Neck = 'Baetyl Pendant',
        -- Ear2 = 'Etiolation Earring',
        -- Body = 'Taeon Tabard',
        -- Hands = 'Leyline Gloves',
        -- Ring1 = 'Prolix Ring',
        -- Legs = 'Enif Cosciales',
    },

    Preshot = {
    },
    Midshot = {
        Head = 'Malignance Chapeau',
        -- Neck = 'Iskur Gorget',
        -- Ear1 = 'Telos Earring',
        -- Ear2 = 'Crep. Earring',
        -- Body = 'Mummu Jacket +2',
        -- Hands = 'Plun. Armlets +3',
        -- Ring2 = 'Dingir Ring',
        Waist = 'Eschan Stone',
    },

    Weap_Default = {
        Main = 'Ternion Dagger +1',
        Sub = 'Gleti\'s Knife',
    },


    Ws_Default = {
        Head = 'Mummu Bonnet +2',
        Neck = 'Rep. Plat. Medal',
        Ear1 = 'Sherida Earring',
        Ear2 = 'Moonshade Earring',
        Body = 'Meg. Cuirie +2',
        Hands = 'Meg. Gloves +2',
        Ring1 = 'Epona\'s Ring',
        Ring2 = 'Mummu Ring',
        -- Back = { Name = 'Toutatis\'s Cape', Augment = { [1] = 'Accuracy+20', [2] = 'Weapon skill damage +10%', [3] = 'Attack+20', [4] = 'DEX+20' } },
        Waist = 'Sailfi Belt +1',
        Legs = 'Meg. Chausses +2',
        Feet = 'Mummu Gamashes +2',
    },
    Ws_Default_SA = {
    },
    Ws_Default_TA = {
    },
    Ws_Default_SATA = {
    },
    Ws_Hybrid = {
        -- Head = 'Nyame Helm',
        -- Body = 'Gleti\'s Cuirass',
        -- Legs = 'Gleti\'s Breeches',
        -- Feet = 'Gleti\'s Boots',
    },
    Ws_Hybrid_SA = {},
    Ws_Hybrid_TA = {},
    Ws_Hybrid_SATA = {},
    Ws_Acc = {
    },
    Ws_Acc_SA = {},
    Ws_Acc_TA = {},
    Ws_Acc_SATA = {},

    Evis_Default = {
        -- Head = { Name = 'Adhemar Bonnet +1', AugPath='B' },
        -- Neck = 'Fotia Gorget',
        -- Ear1 = 'Odr Earring',
        -- Ear2 = 'Mache Earring +1',
        -- Body = { Name = 'Plunderer\'s Vest +3', AugTrial=5477 },
        -- Hands = 'Meg. Gloves +2',
        -- Ring1 = 'Beithir Ring',
        -- Ring2 = 'Karieyh Ring +1',
        -- Back = { Name = 'Toutatis\'s Cape', Augment = { [1] = 'Accuracy+20', [2] = 'Weapon skill damage +10%', [3] = 'Attack+20', [4] = 'DEX+20' } },
        -- Waist = 'Fotia Belt',
        -- Legs = 'Gleti\'s Breeches',
        -- Feet = { Name = 'Herculean Boots', Augment = { [1] = 'Accuracy+30', [2] = 'Weapon skill damage +8%', [3] = 'Attack+6', [4] = 'Mag. Acc.+2' } },
    },
    Evis_Default_SA = {
    },
    Evis_Default_TA = {

    },
    Evis_Default_SATA = {
    },
    Evis_Hybrid = {
    },
    Evis_Hybrid_SA = {},
    Evis_Hybrid_TA = {},
    Evis_Hybrid_SATA = {},
    Evis_Acc = {
    },
    Evis_Acc_SA = {},
    Evis_Acc_TA = {},
    Evis_Acc_SATA = {},


    SATA = {

    },
    SA = {

    },
    TA = {

    },
    TH = {
        -- Hands = 'Plun. Armlets +3',
        -- Feet = { Name = 'Herculean Boots', Augment = { [1] = 'Potency of "Cure" effect received+5%', [2] = 'Mag. Acc.+19', [3] = 'Accuracy+21', [4] = '"Mag. Atk. Bns."+19', [5] = '"Treasure Hunter"+2' } },
        Ammo = 'Per. Lucky Egg',
        Head = 'Wh. Rarab Cap +1',
    },
    Flee = {
        -- Feet = 'Pill. Poulaines +2',
    },
    Movement = {
        Ring1 = 'Shneddick Ring',
	},
};
profile.Sets = sets;

profile.Packer = {
    -- {Name = 'Tropical Crepe', Quantity = 'all'},
    {Name = 'Rolan. Daifuku', Quantity = 'all'},
    {Name = 'Stone Arrow', Quantity = 'all'},
    -- {Name = 'Warp Ring'},
    { Name = 'Toolbag (Shihe)', Quantity = 12 },
    { Name = 'Caliburnus'},
};

profile.OnLoad = function()
	gSettings.AllowAddSet = true;
    gcinclude.Initialize();

    --[[ Set you job macro defaults here]]
    AshitaCore:GetChatManager():QueueCommand(1, '/macro book 2');
    AshitaCore:GetChatManager():QueueCommand(1, '/macro set 1');
end

profile.OnUnload = function()
    gcinclude.Unload();
end

profile.HandleCommand = function(args)
    gcinclude.HandleCommands(args);
end

profile.HandleDefault = function()
    gFunc.EquipSet(sets.Idle);
    local sa = gData.GetBuffCount('Sneak Attack');
    local ta = gData.GetBuffCount('Trick Attack');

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

    if (sa == 1) and (ta == 1) then
        gFunc.EquipSet('SATA');
    elseif (sa == 1) then
        gFunc.EquipSet('SA');
    elseif (ta == 1) then
        gFunc.EquipSet('TA');
    end

    gcinclude.CheckDefault ();
    if (gcdisplay.GetToggle('DTset') == true) then gFunc.EquipSet(sets.Dt) end;
    if (gcdisplay.GetToggle('Kite') == true) then gFunc.EquipSet(sets.Movement) end;
end

profile.HandleAbility = function()
    local ability = gData.GetAction();
	if string.match(ability.Name, 'Flee') then
		gFunc.EquipSet(sets.Flee);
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
        local sa = gData.GetBuffCount('Sneak Attack');
        local ta = gData.GetBuffCount('Trick Attack');

        gFunc.EquipSet(sets.Ws_Default)
        if (gcdisplay.GetCycle('MeleeSet') ~= 'Default') then
        gFunc.EquipSet('Ws_' .. gcdisplay.GetCycle('MeleeSet')) end
        if (sa == 1) and (ta == 1) then
            gFunc.EquipSet('Ws_' .. gcdisplay.GetCycle('MeleeSet') .. '_SATA');
        elseif (sa == 1) then
            gFunc.EquipSet('Ws_' .. gcdisplay.GetCycle('MeleeSet') .. '_SA');
        elseif (ta == 1) then
            gFunc.EquipSet('Ws_' .. gcdisplay.GetCycle('MeleeSet') .. '_TA');
        end

        if string.match(ws.Name, 'Evisceration') then
            gFunc.EquipSet(sets.Evis_Default)
            if (gcdisplay.GetCycle('MeleeSet') ~= 'Default') then
            gFunc.EquipSet('Evis_' .. gcdisplay.GetCycle('MeleeSet')); end
            if (sa == 1) and (ta == 1) then
                gFunc.EquipSet('Evis_' .. gcdisplay.GetCycle('MeleeSet') .. '_SATA');
            elseif (sa == 1) then
                gFunc.EquipSet('Evis_' .. gcdisplay.GetCycle('MeleeSet') .. '_SA');
            elseif (ta == 1) then
                gFunc.EquipSet('Evis_' .. gcdisplay.GetCycle('MeleeSet') .. '_TA');
            end
        end
    end
end

return profile;
