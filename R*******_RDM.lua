local profile = {};
gcinclude = gFunc.LoadFile('common\\gcinclude.lua');

local sets = {

    Idle = {
        Main = 'Sakpata\'s Sword',
        Sub = 'Sacro Bulwark',
        Ammo = 'Staunch Tathlum',
        Head = 'Nyame Helm',
        Neck = { Name = 'Loricate Torque +1', AugPath='A' },
        Ear1 = 'Infused Earring',
        Ear2 = 'Eabani Earring',
        Body = 'Nyame Mail',
        Hands = 'Nyame Gauntlets',
        Ring2 = 'Murky Ring',
        Ring1 = { Name = 'Metamor. Ring +1', AugPath='A' },
        Back = 'Solemnity Cape',
        Waist = 'Flume Belt',
        Legs = 'Nyame Flanchard',
        Feet = 'Nyame Sollerets',
    },
    Resting = {},
    Idle_Regen = {
        Ammo = 'Homiliary',
        -- Head = 'Befouled Crown',
        -- Neck = 'Bathy Choker +1',
        Ear1 = 'Infused Earring',
        Ring2 = 'Chirich Ring +1',
        Neck = 'Sanctity Necklace',
    },
    Idle_Refresh = { -- 16
        Main = 'Daybreak',
        Sub = 'Sacro Bulwark',
        Ammo = 'Homiliary', -- 1
        Head = 'Viti. Chapeau +4', --3
        Neck = 'Sibyl Scarf', --1
        Ear1 = 'Odnowa Earring +1',
        -- Ear2 = '',
        Body = 'Lethargy Sayon +3', --4
        Hands = { Name = 'Chironic Gloves', Augment = { [1] = '"Mag. Atk. Bns."+14', [2] = '"Refresh"+1', [3] = 'AGI+9', [4] = 'Mag. Acc.+25' } },
        Ring1 = 'Stikini Ring +1',  --1
        Ring2 = 'Stikini Ring +1', --1
        Waist = 'Flume Belt',
        Legs = { Name = 'Chironic Hose', Augment = { [1] = '"Mag. Atk. Bns."+12', [2] = 'Mag. Acc.+12', [3] = 'Pet: Attack+24', [4] = '"Refresh"+2', [5] = 'Pet: Rng.Atk.+24', [6] = 'Pet: STR+4' } },
        Feet = { Name = 'Chironic Slippers', Augment = { [1] = '"Fast Cast"+3', [2] = '"Cure" potency +2%', [3] = 'Accuracy+2', [4] = '"Refresh"+2', [5] = 'Attack+2' } },
    },
    Town = {
        Main = 'Crocea Mors',
        Sub = 'Diamond Aspis',
        -- Range = 'Ullr',
        Range = 'displaced',
        Head = 'Viti. Chapeau +4',
        Neck = 'Dls. Torque +2',
        Ear1 = 'Eabani Earring',
        Ear2 = 'Alabaster Earring',
        Body = 'Viti. Tabard +4',--15
        Hands = 'Viti. Gloves +4', -- 24
        -- Ring1 = 'Stikini Ring +1',
        Ring2 = 'Stikini Ring +1',
        Back = 'Solemnity Cape',
        Waist = { Name = 'Sailfi Belt +1', AugPath='A' },
        Legs = 'Malignance Tights',
        Feet = 'Malignance Boots',
    },
    Dt = {},
    Dt_Default = {
        Main = 'Sakpata\'s Sword',
        Sub = 'Sacro Bulwark',
        Ammo = 'Staunch Tathlum',
        Head = 'Malignance Chapeau',
        Ear2 = 'Alabaster Earring',
        Neck = { Name = 'Loricate Torque +1', AugPath='A' },
        Body = 'Nyame Mail',
        Hands = 'Nyame Gauntlets',
        Ring2 = 'Murky Ring',
        Back = 'Solemnity Cape',
        Waist = 'Flume Belt',
        Legs = 'Nyame Flanchard',
        Feet = 'Nyame Sollerets',
    },
    Dt_Engaged = {
        Sub = 'Sacro Bulwark',
        Ammo = 'Staunch Tathlum',
        Head = 'Malignance Chapeau',
        Ear2 = 'Alabaster Earring',
        Neck = { Name = 'Loricate Torque +1', AugPath='A' },
        Body = 'Nyame Mail',
        Hands = 'Nyame Gauntlets',
        Ring2 = 'Murky Ring',
        Back = 'Solemnity Cape',
        Waist = 'Flume Belt',
        Legs = 'Nyame Flanchard',
        Feet = 'Nyame Sollerets',
    },

    Tp_Default = { -- PDT:-37, MDT:-50
        -- Sub = 'Sacro Bulwark',
        Ammo = 'Coiste Bodhar',
        Head = 'Malignance Chapeau',
        Neck = 'Anu Torque',
        Ear1 = 'Sherida Earring',
        Ear2 = 'Dedition Earring',
        Body = 'Malignance Tabard',
        Hands = 'Malignance Gloves',
        Ring1 = 'Chirich Ring +1',
        Ring2 = 'Crepuscular Ring',
        Back = 'Null Shawl',
        Waist = 'Windbuffet Belt +1',
        Legs = 'Malignance Tights',
        feet = 'Carmine Greaves +1',
    },
    Tp_Dw_Default = {
        Ear1 = 'Suppanomimi',
        Ear2 = 'Eabani Earring',
        Back = { Name = 'Sucellos\'s Cape', Augment = { [1] = 'Accuracy+30', [2] = '"Dual Wield"+10', [3] = 'Attack+20', [4] = 'DEX+20' } },
        Waist = 'Reiki Yotai',
    },
    Tp_Hybrid = { -- PDT:-50, MDT:-50
        Ammo = 'Coiste Bodhar',
        Head = 'Malignance Chapeau',
        Neck = 'Anu Torque',
        Ear1 = 'Sherida Earring',
        Ear2 = 'Dedition Earring',
        Body = 'Malignance Tabard',
        Hands = 'Malignance Gloves',
        Ring1 = 'Murky Ring',
        Ring2 = 'Petrov Ring',
        Back = 'Null Shawl',
        Waist = 'Windbuffet Belt +1',
        Legs = 'Malignance Tights',
        feet = 'Malignance Boots',
    },
    Tp_Dw_Hybrid = {
        Ear1 = 'Suppanomimi',
        Ear2 = 'Eabani Earring',
        Back = { Name = 'Sucellos\'s Cape', Augment = { [1] = 'Accuracy+30', [2] = '"Dual Wield"+10', [3] = 'Attack+20', [4] = 'DEX+20' } },
        Waist = 'Reiki Yotai',
    },
    Tp_Acc = {
        Ammo = 'Coiste Bodhar',
        Head = 'Malignance Chapeau',
        Neck = 'Anu Torque',
        Ear1 = 'Suppanomimi',
        Ear2 = 'Eabani Earring',
        Body = 'Malignance Tabard',
        Hands = 'Malignance Gloves',
        Ring1 = 'Chirich Ring +1',
        Ring2 = 'Chirich Ring',
        Back = { Name = 'Sucellos\'s Cape', Augment = { [1] = 'Accuracy+30', [2] = '"Dual Wield"+10', [3] = 'Attack+20', [4] = 'DEX+20' } },
        Waist = 'Orpheus\'s Sash',
        Legs = 'Malignance Tights',
        feet = 'Malignance Boots',
    },

    Range = {
        Range = 'Ullr',
        Ammo = 'Stone Arrow',
    },
    Precast = {--30 from traits, 60fc from gear, 9qc from gear
        Main = 'Crocea Mors', -- 20fc
        Range = 'displaced',
        Ammo = 'Impatiens', --2qc
        Head = 'Atro. Chapeau +4',--12
        Neck = 'Baetyl Pendant',--4
        Ear1 = 'Malignance Earring',--4
        Ear2 = 'Leth. Earring +1',--7
        Body = 'Viti. Tabard +4',--15
        Ring1 = 'Kishar Ring',--4
        -- Ring2 = 'Prolix Ring',--2
        Back = 'Perimede Cape', --4qc
        Waist = 'Witful Belt',--3, --3qc
        Legs = 'Aya. Cosciales +2', --6
        Feet = 'Merlinic Crackows',--5
    },
    Cure_Precast = {
        Sub = 'Sacro Bulwark',
        Ear1 = 'Mendi. Earring',
        Feet = { Name = 'Vanya Clogs', AugPath='D'},
    },
    Enhancing_Precast = {
        Waist = 'Siegel Sash',
    },
    Impact_Precast = {
        Head = 'displaced',
        Body = 'Crepuscular Cloak',
    },
    Stoneskin_Precast = {
        Main = 'Sakpata\'s Sword',
        Sub = 'Ammurapi Shield',
        Ammo = 'Staunch Tathlum',
        Head = 'Atro. Chapeau +4',
        -- Neck = 'Unmoving Collar +1',
        -- Ear1 = 'Earthcry Earring',
        -- Ear2 = 'Etiolation Earring',
        Body = 'Viti. Tabard +4',
        -- Hands = 'Stone Mufflers',
        Ring1 = 'Gelatinous Ring +1',
        Ring2 = 'Murky Ring',
        -- Back = 'Sucello\'s Cape' HP, 20EVA/MEVA, -10PDT, 10FC
        Waist = 'Siegel Sash',
        Legs = 'Shedir Seraweels',
        Feet = 'Nyame Sollerets',
    },

    Impact = {
        Sub = 'Ammurapi Shield',
        Range = 'Ullr',
        Head = 'displaced',
        Neck = 'Dls. Torque +2',
        Ear1 = 'Malignance Earring',
        Ear2 = 'Snotra Earring',
        Body = 'Crepuscular Cloak',
        Hands = 'Leth. Ganth. +3',
        Ring1 = 'Stikini Ring +1',
        Ring2 = { Name = 'Metamor. Ring +1', AugPath='A' },
        -- Back = '',
        Waist = 'Acuity Belt +1',
        Legs = 'Leth. Fuseau +3',
        Feet = 'Leth. Houseaux +3',
    },

    Cure = {--I cap is 50, II cap is 30
        Main = 'Daybreak',--I 30
        Sub = 'Ammurapi Shield',
        Ammo = 'Regal Gem',
        Head = { Name = 'Vanya Hood', AugPath='B' },
        Neck = 'Incanter\'s Torque',
        Ear1 = 'Meili Earring',--I 5
        Ear2 = 'Regal Earring',
        Body = { Name = 'Vanya Robe', AugPath='B' },
        Hands = 'Malignance Gloves',
        -- Hands = 'Telchine Gloves',--I 9
        Ring1 = 'Stikini Ring +1',
        Ring2 = 'Sirona\'s Ring',
        Back = 'Solemnity Cape',--I 7
        Waist = 'Bishop\'s Sash',
        -- Waist = 'Luminary Sash',
        Legs = 'Atro. Tights +4',--I 10 and skill
        Feet = { Name = 'Vanya Clogs', AugPath='B' },
    },
    Self_Cure = {--cap 30
        Waist = 'Gishdubar Sash',
    },
    Dt_Cure = {
        Ammo = 'Staunch Tathlum',
        Neck = 'Loricate Torque +1',--I 5
        Body = 'Bunzi\'s Robe',
        Ring1 = 'Murky Ring',
        Waist = 'Plat. Mog. Belt',
    },
    Regen = {
        Main = 'Bolelabunga',
        Sub = 'Ammurapi Shield',
        Body = 'Viti. Tabard +4',
    },
    Cursna = {
        Ammo = 'Impatiens',
        Neck = 'Debilis Medallion',
        Ear1 = 'Meili Earring',
        -- Ear2 = 'Beatific Earring',
        Body = 'Viti. Tabard +4',
        Ring1 = 'Haoma\'s Ring',
        Ring2 = 'Menelaus\'s Ring',
        Back = 'Oretan. Cape +1',
		Waist = 'Bishop\'s Sash',
        -- Legs = '',
    },

    Duration_Enhancing = {
        -- Main = 'Pukulatmuj +1', -- 11
        -- Main = 'Colada', -- 11 Enh Duration +4
        -- Sub = 'Forfend +1', -- 10
        Sub = 'Ammurapi Shield', -- 10
        Head = 'Leth. Chappel +3',
        Neck = 'Dls. Torque +2', --10
        -- Ear1 = 'Andoaa Earring', --5
        Ear1 = 'Leth. Earring +1', --5
        Ear2 = 'Mimir Earring', -- 10
        Body = 'Lethargy Sayon +3', -- 24
        Hands = 'Atro. Gloves +4', -- 25
        Ring1 = 'Stikini Ring +1', --8
        Ring2 = { Name = 'Metamor. Ring +1', AugPath='A' },
        -- Back = { Name = 'Ghostfyre Cape', Augment = { [1] = 'Enha.mag. skill +7', [2] = 'Enh. Mag. eff. dur. +18', [3] = 'Enfb.mag. skill +7' } }, --7
        Back = { Name = 'Ghostfyre Cape', Augment = { [1] = 'Enha.mag. skill +7', [2] = 'Enh. Mag. eff. dur. +18', [3] = 'Enfb.mag. skill +7' } }, --7
        Waist = 'Embla Sash', -- 5
        Legs = 'Atro. Tights +4', -- 22
        Feet = 'Leth. Houseaux +3', -- 35
    },
    Self_Enhancing = { -- Enhancing Duration Sets: Barspell, Blink, Haste, Haste II, Flurry, Flurry II
        Main = 'Pukulatmuj +1', -- 11
        Sub = 'Forfend +1', -- 10
        Ammo = 'Staunch Tathlum',
        -- Head = 'Befouled Crown', -- 16
        Neck = 'Incanter\'s Torque', --10
        Ear1 = 'Andoaa Earring', --5
        Ear2 = 'Mimir Earring', -- 10
        Body = 'Viti. Tabard +4', -- 24
        Hands = 'Viti. Gloves +4', -- 25
        Ring1 = 'Stikini Ring +1', --8
        Ring2 = 'Stikini Ring +1', -- 8
        Back = { Name = 'Ghostfyre Cape', Augment = { [1] = 'Enha.mag. skill +7', [2] = 'Enh. Mag. eff. dur. +18', [3] = 'Enfb.mag. skill +7' } }, --7
        Waist = 'Olympus Sash', -- 5
        Legs = 'Atro. Tights +4', -- 22
        Feet = 'Leth. Houseaux +3', -- 35
    },
    Barstatus_Enhancing = {
        Neck = 'Sroda Necklace',
    },
    Aquaveil = {
        Main = 'Grioavolr',
        Sub = 'displaced',
        -- Sub = 'Magic Strap',
        Ammo = 'Staunch Tathlum',
        -- Head = 'Amalric Coif +1',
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
        -- Feet = 'Amalric Nails +1',
    },
    Stoneskin = {
        Main = 'Sakpata\'s Sword',
        Sub = 'Ammurapi Shield',
        Ammo = 'Staunch Tathlum',
        Head = 'Atro. Chapeau +4',
        Neck = 'Unmoving Collar +1',
        -- Ear1 = 'Earthcry Earring',
        -- Ear2 = 'Etiolation Earring',
        Body = 'Viti. Tabard +4',
        -- Hands = 'Stone Mufflers',
        Ring1 = 'Gelatinous Ring +1',
        Ring2 = 'Murky Ring',
        -- Back = 'Sucello\'s Cape', -- HP, 20EVA/MEVA, -10PDT, 10FC
        Waist = 'Siegel Sash',
        Legs = 'Shedir Seraweels',
        Feet = 'Nyame Sollerets',
    },
    Phalanx = { --19 from gear
        Main = 'Sakpata\'s Sword', --5
        -- Sub = 'Egeking',
        -- Sub = 'Colada', --phalanx +5
        Ammo = 'Staunch Tathlum',
        Head = { Name = 'Chironic Hat', Augment = { [1] = '"Mag. Atk. Bns."+24', [2] = 'Accuracy+3', [3] = 'Phalanx +3', [4] = 'Attack+3', [5] = 'Haste+2' } }, --3
        Ear1 = 'Mimir Earring',
        Ear2 = 'Leth. Earring +1',
        Neck = 'Incanter\'s Torque',
        Body = { Name = 'Chironic Doublet', Augment = { [1] = 'Pet: AGI+8', [2] = 'Mag. Acc.+14', [3] = 'Phalanx +3', [4] = 'AGI+7', [5] = '"Mag. Atk. Bns."+14' } }, --3
        Hands = { Name = 'Chironic Gloves', Augment = { [1] = 'Pet: Rng. Acc.+19', [2] = 'Phalanx +3', [3] = 'Pet: Accuracy+19', [4] = 'INT+11' } }, -- 3
        Ring1 = 'Stikini Ring +1',
        Ring2 = 'Stikini Ring +1',
        Back = 'Ghostfyre Cape',
        Waist = 'Embla Sash',
        Legs = { Name = 'Chironic Hose', Augment = { [1] = 'Phalanx +3', [2] = 'AGI+10', [3] = 'INT+4' } }, --3
        Feet = { Name = 'Chironic Slippers', Augment = { [1] = 'Mag. crit. hit dmg. +5%', [2] = 'Mag. Acc.+1', [3] = 'Phalanx +2', [4] = '"Mag. Atk. Bns."+1', [5] = 'INT+9' } }, --2
    },
    Refresh = {
        Main = 'Colada',
        Sub = 'Ammurapi Shield',
        Ammo = 'Staunch Tathlum',
        -- Head = 'Amalric Coif +1',
        Neck = 'Dls. Torque +2',
        Ear1='Odnowa Earring +1',
        Ear2='Leth. Earring +1',
        Body = 'Atrophy Tabard +4',
        Hands = 'Atro. Gloves +4',
        Ring1 = 'Murky Ring',
        Ring2 = 'Gelatinous Ring +1',
        Back = { Name = 'Ghostfyre Cape', Augment = { [1] = 'Enha.mag. skill +7', [2] = 'Enh. Mag. eff. dur. +18', [3] = 'Enfb.mag. skill +7' } },
        Waist = 'Embla Sash',
        Legs = 'Leth. Fuseau +3',
        Feet = 'Leth. Houseaux +3'
    },
    Self_Refresh = {
        Main = 'Colada',
        Sub = 'Ammurapi Shield',
        Ammo = 'Staunch Tathlum',
        -- Head = 'Amalric Coif +1',
        Neck = 'Dls. Torque +2',
        Ear1='Odnowa Earring +1',
        Ear2='Leth. Earring +1',
        Body = 'Atrophy Tabard +4',
        Hands = 'Atro. Gloves +4',
        Ring1 = 'Murky Ring',
        Ring2 = 'Gelatinous Ring +1',
        Back = { Name = 'Ghostfyre Cape', Augment = { [1] = 'Enha.mag. skill +7', [2] = 'Enh. Mag. eff. dur. +18', [3] = 'Enfb.mag. skill +7' } },
		Waist = 'Gishdubar Sash',
        Legs = 'Leth. Fuseau +3',
        Feet = 'Leth. Houseaux +3'
    },

    Enfeebling = {
        Main = 'Bunzi\'s Rod',
        Sub = 'Ammurapi Shield',
        Range = 'Ullr',
        Head = 'Viti. Chapeau +4',
        Neck = 'Dls. Torque +2',
        Ear1 = 'Snotra Earring',
        Ear2 = 'Malignance Earring',
        Body = 'Lethargy Sayon +3',
        Hands = 'Malignance Gloves',
        Ring1 = 'Kishar Ring',
        Ring2 = { Name = 'Metamor. Ring +1', AugPath='A' },
        Back = { Name = 'Sucellos\'s Cape', Augment = { [1] = '"Fast Cast"+10', [2] = 'Mag. Acc.+20', [3] = 'Phys. dmg. taken -10%', [4] = 'MND+30', [5] = 'Magic Damage+20' } },
        Waist = { Name = 'Acuity Belt +1', AugPath='A' },
        Legs = 'Chironic hose',
        -- Feet = { Name = 'Medium\'s Sabots', Augment = { [1] = 'MND+6', [2] = '"Conserve MP"+5', [3] = 'MP+40', [4] = '"Cure" potency +3%' } },
        Feet = 'Viti. Boots +4',
    },
    Enfeebling_ACC = {
        Head = 'Viti. Chapeau +4',
        Neck = 'Dls. Torque +2',
        Ear1 = 'Snotra Earring',
        Ear2 = 'Regal Earring',
        Body = 'Atrophy Tabard +4',
        Hands = 'Atro. Gloves +4',
        Ring1 = 'Stikini Ring +1',
        Ring2 = 'Stikini Ring +1',
    },
    Enfeebling_Mind = { -- Mind Scaling Spells: Paralyze, Paralyze II, Addle, Addle II, Slow, Slow II
        Main = 'Daybreak',
        Sub = 'Ammurapi Shield',
        Ammo = 'Regal Gem',
        Head = 'Viti. Chapeau +4',
        Neck = 'Dls. Torque +2',
        Ear1 = 'Regal Earring',
        Ear2 = 'Snotra Earring',
        Body = 'Lethargy Sayon +3',
        Hands = 'Leth. Ganth. +3',
        Ring1 = 'Stikini Ring +1',
        Ring2 = { Name = 'Metamor. Ring +1', AugPath='A' },
        Back = { Name = 'Sucellos\'s Cape', Augment = { [1] = '"Fast Cast"+10', [2] = 'Mag. Acc.+20', [3] = 'Phys. dmg. taken -10%', [4] = 'MND+30', [5] = 'Magic Damage+20' } },
        Waist = { Name = 'Obstin. Sash', AugPath='A' },
        Legs = "Leth. Fuseau +3",
        Feet = 'Viti. Boots +4',
    },
    Enfeebling_Int = { -- Intelligence Scaling Spells: Blind, Blind II
        Main = 'Marin Staff +1',          -- Type:A / Rank:15
        Sub = 'Enki Strap',
        Ammo = 'Regal Gem',
        Head = 'Viti. Chapeau +4',
        Neck = 'Dls. Torque +2',
        Ear1 = 'Regal Earring',
        Ear2 = 'Snotra Earring',
        Body = 'Lethargy Sayon +3',
        Hands = 'Regal Cuffs',
        Ring1 = { Name = 'Metamor. Ring +1', AugPath='A' },
        Ring2 = 'Kishar Ring',
        Back = { Name = 'Sucellos\'s Cape', Augment = { [1] = '"Mag. Atk. Bns."+10', [2] = 'Magic Damage+20', [3] = 'INT+30', [4] = 'Mag. Acc.+20' } },
        Waist = 'Acuity Belt +1',         -- Type:A / Rank:15
        Legs = { Name = 'Psycloth Lappas', AugPath='A' }, -- Type:A / Rank:15
        Feet = 'Viti. Boots +4',
    },
    Enfeebling_Potency = { -- Skill Based Spells: Frazzle III, Distract III, Poison, Poison II
        Ammo = 'Regal Gem',
        Head = 'Viti. Chapeau +4',
        Neck = 'Null loop',
        Ear1 = 'Malignance Earring',
        Ear2 = 'Snotra Earring',
        Body = 'Lethargy Sayon +3',
        Hands = 'Leth. Ganth. +3',
        Ring1 = 'Stikini Ring +1',
        Ring2 = 'Stikini Ring +1',
        Back = { Name = 'Sucellos\'s Cape', Augment = { [1] = '"Mag. Atk. Bns."+10', [2] = 'Magic Damage+20', [3] = 'INT+30', [4] = 'Mag. Acc.+20' } },
        Waist = { Name = 'Obstin. Sash', AugPath='A' },
        Legs = 'Leth. Fuseau +3',
        Feet = 'Viti. Boots +4',
    },
    Enfeebling_Pure_Macc = { -- Pure Magic Accuracy Spells: Frazzle II, Dispel, Gravity
        Main = "Daybreak",
        Sub = "Ammurapi Shield",
        Range = "Ullr",
        Head = "Atro. Chapeau +4",
        Neck = "Null Loop",
        Ear1 = "Regal Earring",
        Ear2 = "Snotra Earring",
        Body = "Atrophy Tabard +4",
        Hands = "Leth. Ganth. +3",
        Ring1 = "Stikini Ring +1",
        Ring2 = "Stikini Ring +1",
        Back = 'Null Shawl',
        Waist = "Null Belt",
        Legs = "Leth. Fuseau +3",
        Feet = "Viti. Boots +4"
    },
    Gravity = {
        Body = 'Lethargy Sayon +3',
    },
    Potency_Duration_Enfeebling = { -- Magic Accuracy & Duration Spells: Sleep, Sleep II, Bind, Break, Silence
        -- Main = 'Contemplator +1', -- Type:A/Rank:15
        -- Sub = 'Enki Strap',
        Range = 'Ullr',
        Head = 'Viti. Chapeau +4',
        Neck = 'Dls. Torque +2',
        Ear1 = 'Regal Earring',
        Ear2 = 'Snotra Earring',
        Body = 'Lethargy Sayon +3',
        Hands = 'Regal Cuffs',
        Ring1 = 'Stikini Ring +1',
        Ring2 = 'Kishar Ring',
        Back = { Name = 'Sucellos\'s Cape', Augment = { [1] = '"Mag. Atk. Bns."+10', [2] = 'Magic Damage+20', [3] = 'INT+30', [4] = 'Mag. Acc.+20' } },
        -- Waist = 'Luminary Sash',
        Legs = { Name = 'Psycloth Lappas', AugPath='B' }, -- Type:B/Rank:15
        Feet = 'Viti. Boots +4',
    },
    Inundation = { -- TH Set and Duration
        Ammo = 'Per. Lucky Egg',
        Head = 'Wh. Rarab Cap +1',
        Neck = 'Dls. Torque +2',
        Ring2 = 'Kishar Ring',
        Ear2 = 'Snotra Earring',
        Waist = { Name = 'Obstin. Sash', AugPath='A' },
        Legs = { Name = 'Chironic Hose', Augment = { [1] = 'Weapon Skill Acc.+4', [2] = '"Rapid Shot"+3', [3] = '"Treasure Hunter"+2', [4] = 'Accuracy+1', [5] = '"Mag. Atk. Bns."+9', [6] = 'Attack+1', [7] = 'Mag. Acc.+9' } },
    },
    Drain = {
        Main = 'Bunzi\'s Rod',
        Sub = 'Ammurapi Shield',
        Range = 'Ullr',
        Head = 'Pixie Hairpin +1',
        Neck = 'Erra Pendant',
        Ear1 = 'Regal Earring',
        Ear2 = 'Malignance Earring',
        Body = 'Atrophy Tabard +4',
        Hands = 'Atro. Gloves +4',
        Ring1 = 'Kishar Ring',
        Ring2 = { Name = 'Metamor. Ring +1', AugPath='A' },
        -- Back = { Name = 'Aurist\'s Cape +1', AugPath='A' },
        Waist = 'Fucho-no-Obi',
        Legs = 'Nyame Flanchard',
        Feet = 'Merlinic Crackows',--5
    },

    Nuke = {
        Main = 'Bunzi\'s Rod',
        -- Sub = 'Daybreak', -- need /nin
        Sub = 'Ammurapi Shield',
        Ammo = 'Ghastly Tathlum +1',
        Head = 'Leth. Chappel +3',
        Neck = 'Sibyl Scarf',
        Ear1 = 'Regal Earring',
        Ear2 = 'Malignance Earring',
        Body = 'Lethargy Sayon +3',
        Hands = 'Leth. Ganth. +3',
        Ring1 = 'Freke Ring',
        Ring2 = { Name = 'Metamor. Ring +1', AugPath='A' },
        Back = { Name = 'Sucellos\'s Cape', Augment = { [1] = '"Mag. Atk. Bns."+10', [2] = 'Magic Damage+20', [3] = 'INT+30', [4] = 'Mag. Acc.+20' } },
        Waist = 'Orpheus\'s Sash',
        Legs = 'Leth. Fuseau +3',
        Feet = 'Viti. Boots +4',
    },
    NukeACC = {};
    Burst = {
        Main = 'Bunzi\'s Rod', -- 10 and 0
        -- Sub = 'Daybreak', -- /nin
        Sub = 'Ammurapi Shield',
        Ammo = 'Ghastly Tathlum +1',
        Head = 'Ea Hat',
        Neck = 'Sibyl Scarf',
        Ear1 = 'Regal Earring',
        Ear2 = 'Malignance Earring',
        Body = 'Ea Houppelande',
        Hands = 'Bunzi\'s Gloves',
        Ring1 = { Name = 'Metamor. Ring +1', AugPath='A' },
        Ring2 = 'Freke Ring',
        Back = { Name = 'Sucellos\'s Cape', Augment = { [1] = '"Mag. Atk. Bns."+10', [2] = 'Magic Damage+20', [3] = 'INT+30', [4] = 'Mag. Acc.+20' } },
        Waist = 'Orpheus\'s Sash',
        Legs = 'Leth. Fuseau +3',
        Feet = 'Viti. Boots +4',
    },
    Helix = {},
    -- Mp_Body = {Body = 'Seidr Cotehardie',},

    Preshot = {
    },
    Midshot = {
        Ear1 = 'Telos Earring',
        Ear2 = 'Crep. Earring',
    },

    Weap_Crocea = {
        Main = 'Crocea Mors',
        Sub = 'Ammurapi Shield',
        Sub = 'Thibron',
    },
    Weap_Naegling = {
        Main = 'Naegling',
        Sub = 'Sacro Bulwark',
        Sub = 'Thibron',
    },
    Weap_Daggers = {
        Main = 'Tauret',
        Sub = 'Sacro Bulwark',
        Sub = 'Ternion Dagger +1',
    },
    Weap_L1 = {
        Main = 'Ethereal Dagger',
        Sub = 'Qutrub Knife',
        Range = 'Ullr',
    },
    Weap_SC = {
        Main = 'Crocea Mors',
        Sub = 'Thibron',
        Range = 'Ullr',
        Ammo = 'Stone Arrow',
    },
    Weap_Clubs = {
        Main = 'Maxentius',
        Sub = 'Ammurapi Shield',
        Sub = 'Thibron',
    },

    Ws_Default = {
        Ammo = 'Oshasha\'s Treatise',
        Head = 'Viti. Chapeau +4',
        Neck = 'Rep. Plat. Medal',
        Ear1 = 'Sherida Earring',
        Ear2 = 'Ishvara Earring',
        Body = { Name = 'Nyame Mail', AugPath='B' },
        Hands = 'Atro. Gloves +4',
        Ring1 = 'Cornelia\'s Ring',
        Ring2 = 'Sroda Ring',
        Back = { Name = 'Sucellos\'s Cape', Augment = { [1] = 'STR+20', [2] = 'Accuracy+20', [3] = 'Attack+20', [4] = 'Weapon skill damage +10%' } },
        Waist = { Name = 'Sailfi Belt +1', AugPath='A' },
        Legs = { Name = 'Nyame Flanchard', AugPath='B' },
        Feet = 'Leth. Houseaux +3',
    },

    Savage_Default = { --PDT:-27,  MDT:-46
        Ammo = 'Oshasha\'s Treatise',
        Head = 'Viti. Chapeau +4',
        Neck = 'Rep. Plat. Medal',
        Ear1 = 'Sherida Earring',
        Ear2 = 'Ishvara Earring',
        Body = { Name = 'Nyame Mail', AugPath='B' },
        Hands = 'Atro. Gloves +4',
        Ring1 = 'Cornelia\'s Ring',
        Ring2 = 'Sroda Ring',
        Back = { Name = 'Sucellos\'s Cape', Augment = { [1] = 'STR+20', [2] = 'Accuracy+20', [3] = 'Attack+20', [4] = 'Weapon skill damage +10%' } },
        Waist = { Name = 'Sailfi Belt +1', AugPath='A' },
        Legs = { Name = 'Nyame Flanchard', AugPath='B' },
        Feet = 'Leth. Houseaux +3',
    },
    Savage_Hybrid = { --PDT:-50,  MDT:-50
        Ammo = 'Crepuscular Pebble',
        Head = 'Viti. Chapeau +4',
        Neck = 'Rep. Plat. Medal',
        Ear1 = 'Sherida Earring',
        Ear2 = 'Odnowa Earring +1',
        Body = { Name = 'Nyame Mail', AugPath='B' },
        Hands = { Name = 'Nyame Gauntlets', AugPath='B' },
        Ring1 = 'Cornelia\'s Ring',
        Ring2 = 'Murky Ring',
        Back = { Name = 'Sucellos\'s Cape', Augment = { [1] = 'STR+20', [2] = 'Accuracy+20', [3] = 'Attack+20', [4] = 'Weapon skill damage +10%' } },
        Waist = { Name = 'Sailfi Belt +1', AugPath='A' },
        Legs = { Name = 'Nyame Flanchard', AugPath='B' },
        Feet = 'Leth. Houseaux +3',
    },
    Savage_Acc = {},

    Empyreal_Default = {
        Range = 'Ullr',
        Ammo = 'Stone Arrow',
        Head = 'Malignance Chapeau',
        Body = 'Malignance Tabard',
        Hands = 'Atro. Gloves +4',
        Legs = 'Malignance Tights',
        Feet = 'Leth. Houseaux +3',
    },

    Eviseration_Default = {
        Main = 'Tauret',
        Sub = 'Thibron',
        Ammo = 'Coiste Bodhar',
        Head = 'Blistering Sallet +1',
        Neck = 'Fotia Gorget',
        Ear1 = 'Sherida Earring',
        Ear2 = 'Moonshade Earring',
        Body = 'Viti. Tabard +4',
        Hands = 'Jhakri Cuffs +2',
        Ring1 = 'Cornelia\'s Ring',
        Ring2 = { Name = 'Metamor. Ring +1', AugPath='A' },
        Waist = { Name = 'Sailfi Belt +1', AugPath='A' },
        Back = { Name = 'Sucellos\'s Cape', Augment = { [1] = 'Accuracy+30', [2] = '"Dual Wield"+10', [3] = 'Attack+20', [4] = 'DEX+20' } },
        Legs = 'Jhakri Slops +2',
        Feet = 'Leth. Houseaux +3',
    },
    Sanguine_Default = { -- PDT:-34,  MDT:-50
        -- Main = 'Crocea Mors',
        -- Sub = 'Ammurapi Shield',
        -- Sub = 'Bunzi\'s Rod',
        Ammo = 'Sroda Tathlum',
        Head = 'Pixie Hairpin +1',
        Neck = 'Fotia Gorget',
        Ear1 = 'Malignance Earring',
        Ear2 = 'Regal Earring',
        Body = 'Lethargy Sayon +3',
        Hands = 'Jhakri Cuffs +2',
        Ring1 = 'Freke Ring',
        Ring2 = 'Cornelia\'s Ring',
        Back = { Name = 'Sucellos\'s Cape', Augment = { [1] = 'Weapon skill damage +10%', [2] = 'Magic Damage+20', [3] = 'MND+30', [4] = 'Mag. Acc.+20' } },
        Waist = 'Orpheus\'s Sash',
        Legs = 'Leth. Fuseau +3',
        Feet = 'Leth. Houseaux +3',
    },
    Sanguine_Hybrid = { -- PDT:-50,  MDT:-50
        -- Main = 'Crocea Mors',
        -- Sub = 'Ammurapi Shield',
        -- Sub = 'Bunzi\'s Rod',
        Ammo = 'Sroda Tathlum',
        Head = 'Leth. Chappel +3',
        Neck = 'Fotia Gorget',
        Ear1 = 'Malignance Earring',
        Ear2 = 'Regal Earring',
        Body = 'Lethargy Sayon +3',
        Hands = 'Leth. Ganth. +3',
        Ring1 = 'Freke Ring',
        Ring2 = 'Cornelia\'s Ring',
        Back = { Name = 'Sucellos\'s Cape', Augment = { [1] = 'Weapon skill damage +10%', [2] = 'Magic Damage+20', [3] = 'MND+30', [4] = 'Mag. Acc.+20' } },
        Waist = 'Orpheus\'s Sash',
        Legs = { Name = 'Nyame Flanchard', AugPath='B' },
        Feet = 'Leth. Houseaux +3',
    },
    Seraph_Default = { -- PDT:-34,  MDT:-50
        -- Main = 'Crocea Mors',
        -- Sub = 'Ammurapi Shield',
        -- Sub = 'Daybreak',
        Ammo = 'Sroda Tathlum',
        Head = 'Leth. Chappel +3',
        Neck = 'Fotia Gorget',
        Ear1 = 'Moonshade Earring',
        Ear2 = 'Malignance Earring',
        Body = 'Lethargy Sayon +3',
        Hands = 'Jhakri Cuffs +2',
        Ring1 = 'Freke Ring',
        Ring2 = 'Cornelia\'s Ring',
        -- Back = { Name = 'Sucellos\'s Cape', Augment = { [1] = 'Weapon skill damage +10%', [2] = 'Magic Damage+20', [3] = 'MND+30', [4] = 'Mag. Acc.+20' } },
        Back = { Name = 'Sucellos\'s Cape', Augment = { [1] = 'STR+20', [2] = 'Accuracy+20', [3] = 'Attack+20', [4] = 'Weapon skill damage +10%' } },
        Waist = 'Orpheus\'s Sash',
        Legs = 'Leth. Fuseau +3',
        Feet = 'Leth. Houseaux +3',
    },
    Seraph_Hybrid = { -- PDT:-50, MDT:-50
        -- Main = 'Crocea Mors',
        -- Sub = 'Ammurapi Shield',
        -- Sub = 'Daybreak',
        Ammo = 'Crepuscular Pebble',
        Head = 'Leth. Chappel +3',
        Neck = 'Fotia Gorget',
        Ear1 = 'Odnowa Earring +1',
        Ear2 = 'Moonshade Earring',
        Body = 'Lethargy Sayon +3',
        Hands = 'Leth. Ganth. +3',
        Ring1 = 'Cornelia\'s Ring',
        -- Ring2 = 'Epaminondas\'s Ring',
        Ring2 = 'Gelatinous Ring +1',
        Back = { Name = 'Sucellos\'s Cape', Augment = { [1] = 'STR+20', [2] = 'Accuracy+20', [3] = 'Attack+20', [4] = 'Weapon skill damage +10%' } },
        Waist = 'Orpheus\'s Sash',
        Legs = 'Leth. Fuseau +3',
        Feet = 'Leth. Houseaux +3',
    },
    Red_Lotus_Aeolian_Default = { -- PDT:-34,  MDT:-50
        -- Main = 'Crocea Mors',
        -- Sub = 'Ammurapi Shield',
        -- Sub = 'Thibron',
        Ammo = 'Sroda Tathlum',
        Head = 'Leth. Chappel +3',
        Neck = 'Fotia Gorget',
        Ear1 = 'Malignance Earring',
        Ear2 = 'Regal Earring',
        Body = 'Lethargy Sayon +3',
        Hands = 'Jhakri Cuffs +2',
        Ring1 = 'Cornelia\'s Ring',
        Ring2 = 'Freke Ring',
        Back = { Name = 'Sucellos\'s Cape', Augment = { [1] = 'STR+20', [2] = 'Accuracy+20', [3] = 'Attack+20', [4] = 'Weapon skill damage +10%' } },
        Waist = 'Orpheus\'s Sash',
        Legs = 'Leth. Fuseau +3',
        Feet = 'Leth. Houseaux +3',
    },
    Red_Lotus_Aeolian_Hybrid = { -- PDT:-50, MDT:-50
        -- Main = 'Crocea Mors',
        -- Sub = 'Ammurapi Shield',
        -- Sub = 'Thibron',
        Ammo = 'Sroda Tathlum',
        Head = 'Leth. Chappel +3',
        Neck = 'Fotia Gorget',
        Ear1 = 'Malignance Earring',
        Ear2 = 'Regal Earring',
        Body = 'Lethargy Sayon +3',
        Hands = 'Leth. Ganth. +3',
        Ring1 = 'Cornelia\'s Ring',
        Ring2 = 'Freke Ring',
        Back = { Name = 'Sucellos\'s Cape', Augment = { [1] = 'STR+20', [2] = 'Accuracy+20', [3] = 'Attack+20', [4] = 'Weapon skill damage +10%' } },
        Waist = 'Orpheus\'s Sash',
        Legs = { Name = 'Nyame Flanchard', AugPath='B' },
        Feet = 'Leth. Houseaux +3',
    },
    Requiescat_Default = {
        Range = 'displaced',
        Ammo = 'Coiste Bodhar',
        Head = 'Viti. Chapeau +4',
        Neck = 'Fotia Gorget',
        Ear1 = 'Malignance Earring',
        Ear2 = 'Regal Earring',
		Body = 'Viti. Tabard +4',
        Hands = 'Atro. Gloves +4',
        Ring1 = { Name = 'Metamor. Ring +1', AugPath='A' },
        Ring2 = 'Sroda Ring',
        -- Ring2 = 'Rufescent Ring',
        Back = { Name = 'Sucellos\'s Cape', Augment = { [1] = 'Weapon skill damage +10%', [2] = 'Magic Damage+20', [3] = 'MND+30', [4] = 'Mag. Acc.+20' } },
        Waist = 'Fotia Belt',
        Legs = 'Leth. Fuseau +3',
        Feet = 'Leth. Houseaux +3',
    },
    Requiescat_Hybrid = {
        Range = 'displaced',
        Ammo = 'Coiste Bodhar',
        Head = 'Viti. Chapeau +4',
        Neck = 'Fotia Gorget',
        Ear1 = 'Malignance Earring',
        Ear2 = 'Regal Earring',
		Body = 'Viti. Tabard +4',
        Hands = 'Atro. Gloves +4',
        Ring1 = { Name = 'Metamor. Ring +1', AugPath='A' },
        Ring2 = 'Sroda Ring',
        -- Ring2 = 'Rufescent Ring',
        Back = { Name = 'Sucellos\'s Cape', Augment = { [1] = 'Weapon skill damage +10%', [2] = 'Magic Damage+20', [3] = 'MND+30', [4] = 'Mag. Acc.+20' } },
        Waist = 'Fotia Belt',
        Legs = 'Leth. Fuseau +3',
        Feet = 'Leth. Houseaux +3',
    },
    Chant_Default = {
        Ammo = 'Coiste Bodhar',
        Head = 'Aya. Zucchetto +2',
        Neck = 'Fotia Gorget',
        Ear1 = 'Sherida Earring',
        Ear2 = 'Brutal Earring',
        Body = 'Ayanmo Corazza +2',
        Hands = 'Atro. Gloves +4',
        Ring1 = 'Petrov Ring',
        Ring2 = 'Cornelia\'s Ring',
        Back = 'Solemnity Cape',
        Waist = 'Fotia Belt',
        -- Legs = 'Viti. Tights +2',
        Feet = 'Aya. Gambieras +2',
    },
    BlackHalo_Default = { -- PDT:-27,  MDT:-46
        -- Main = 'Maxentius',
        -- Sub = 'Ammurapi Shield',
        -- Sub = 'Thibron',
        Ammo = 'Crepuscular Pebble',
        Head = 'Viti. Chapeau +4',
        Neck = 'Rep. Plat. Medal',
        Ear1 = 'Moonshade Earring',
        Ear2 = 'Regal Earring',
        Body = { Name = 'Nyame Mail', AugPath='B' },
        Hands = 'Atro. Gloves +4',
        Ring1 = 'Sroda Ring',
        Ring2 = 'Epaminondas\'s Ring',
        Back = { Name = 'Sucellos\'s Cape', Augment = { [1] = 'STR+20', [2] = 'Accuracy+20', [3] = 'Attack+20', [4] = 'Weapon skill damage +10%' } },
        Waist = { Name = 'Sailfi Belt +1', AugPath='A' },
        Legs = { Name = 'Nyame Flanchard', AugPath='B' },
        Feet = 'Leth. Houseaux +3',
    },
    BlackHalo_Hybrid = { -- PDT:-50,  MDT:-50
        -- Main = 'Maxentius',
        -- Sub = 'Ammurapi Shield',
        -- Sub = 'Thibron',
        Ammo = 'Oshasha\'s Treatise',
        Head = 'Viti. Chapeau +4',
        Neck = 'Rep. Plat. Medal',
        Ear1 = 'Odnowa Earring +1',
        Ear2 = 'Regal Earring',
        Body = { Name = 'Nyame Mail', AugPath='B' },
        Hands = 'Leth. Ganth. +3',
        Ring1 = 'Murky Ring',
        Ring2 = 'Cornelia\'s Ring',
        Back = { Name = 'Sucellos\'s Cape', Augment = { [1] = 'STR+20', [2] = 'Accuracy+20', [3] = 'Attack+20', [4] = 'Weapon skill damage +10%' } },
        Waist = { Name = 'Sailfi Belt +1', AugPath='A' },
        Legs = { Name = 'Nyame Flanchard', AugPath='B' },
        Feet = 'Leth. Houseaux +3',
    },
    Evisceration_Default = {},

    CS = {
		Body = 'Viti. Tabard +4',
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
        -- Legs = 'Carmine Cuisses +1',
        Ring1 = 'Shneddick Ring',
	},
    Pet_Dt = {},
    Composure = {
        Main = 'Colada',
        Sub = 'Diamond Aspis',
        Ammo = 'Staunch Tathlum',
        Head = 'Leth. Chappel +3',
        Neck = 'Dls. Torque +2',
        Ear1 = 'Malignance Earring',
        Ear2 = 'Leth. Earring +1',
        Body = 'Lethargy Sayon +3',
        Hands = 'Atro. Gloves +4',
        Ring1 = 'Kishar Ring',
        Ring2 = '',
        Back = 'Ghostfyre Cape',
        Waist = 'Embla Sash',
        Legs = 'Leth. Fuseau +3',
        Feet = 'Leth. Houseaux +3',
    },
    Saboteur = {
        Sub = 'Diamond Aspis',
        Ammo = "Regal Gem",
        Head = "Leth. Chappel +3",
        Neck = "Dls. Torque +2",
        Ear1 = "Regal Earring",
        Ear2 = "Snotra Earring",
        Body = "Lethargy Sayon +3",
        Hands = "Leth. Ganth. +3",
        Ring1 = "Kishar Ring",
        Ring2 = "Stikini Ring +1",
        Back = "Sucellos's Cape",
        Waist = "Obstin. Sash",
        Legs = "Leth. Fuseau +3",
        Feet = "Leth. Houseaux +3"
    },
    Spontaneity = {
        Sub = 'Diamond Aspis',
    },
    Stymie = {
        Sub = 'Diamond Aspis',
    },
    -- /lac addset test
    ['test'] = {
        Head = { Name = 'Vanya Hood', AugPath='B' },
        Body = { Name = 'Vanya Robe', AugPath='B' },
        Feet = { Name = 'Vanya Clogs', AugPath='B' },
    },
};
profile.Sets = sets;

profile.Packer = {
    -- {Name = 'Tropical Crepe', Quantity = 'all'},
    {Name = 'Rolan. Daifuku', Quantity = 12},
    {Name = 'Grape Daifuku', Quantity = 12},
    {Name = 'Stone Arrow', Quantity = 'all'},
    { Name = 'Toolbag (Shihe)', Quantity = 12 },
    { Name = 'Caliburnus'},

};

profile.OnLoad = function()
	gSettings.AllowAddSet = true;
    gcinclude.Initialize();

    AshitaCore:GetChatManager():QueueCommand(1, '/macro book 1');
    AshitaCore:GetChatManager():QueueCommand(1, '/macro set 10');
    (function() AshitaCore:GetChatManager():QueueCommand(-1, '/lockstyleset 11') end):once(5);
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
    local meleeSet = gcdisplay.GetCycle('MeleeSet')
    if (player.Status == 'Engaged') then
        gFunc.EquipSet(sets.Tp_Default)
        if (gcdisplay.GetCycle('Weapon') ~= 'Default') then
            gFunc.EquipSet('Weap_'..gcdisplay.GetCycle('Weapon'));
        end
        gFunc.EquipSet('Tp_' .. meleeSet)
        if (gcdisplay.GetToggle('DW') == true ) then
            gFunc.EquipSet('Tp_Dw_' .. meleeSet)
        end
		if (gcdisplay.GetToggle('TH') == true ) then
            gFunc.EquipSet(sets.TH)
        end
    if (gcdisplay.GetToggle('Fight') == false) then
        AshitaCore:GetChatManager():QueueCommand(1, '/fight')
    end
    elseif (player.Status == 'Resting') then
        gFunc.EquipSet(sets.Resting);
    elseif (player.IsMoving == true) then
		gFunc.EquipSet(sets.Movement);
    end

    gcinclude.CheckDefault ();
    if (gcdisplay.GetToggle('DTset') == true) then
        if (player.Status == 'Engaged') then gFunc.EquipSet(sets.Dt_Engaged)
        else gFunc.EquipSet(sets.Dt_Default)
        end
    end
    if (gcdisplay.GetToggle('Kite') == true) then gFunc.EquipSet(sets.Movement) end;
end

profile.HandleAbility = function()
    local ability = gData.GetAction();

    if ability.Name == 'Chainspell' then gFunc.EquipSet(sets.CS);
    elseif ability.Name == 'Composure' then gFunc.EquipSet(sets.Composure);
    elseif ability.Name == 'Saboteur' then gFunc.EquipSet(sets.Saboteur);
    elseif ability.Name == 'Spontaneity' then gFunc.EquipSet(sets.Spontaneity);
    elseif ability.Name == 'Stymie' then gFunc.EquipSet(sets.Stymie);
    end

    gcinclude.CheckCancels();
end

profile.HandleItem = function()
    local item = gData.GetAction();

	if string.match(item.Name, 'Holy Water') then gFunc.EquipSet(gcinclude.sets.Holy_Water) end
end

profile.HandlePrecast = function()
    local spell = gData.GetAction();
    gFunc.EquipSet(sets.Precast)
    if string.match(spell.Name, 'Dispelga') then
        gFunc.Equip('Main', 'Daybreak');
    elseif string.match(spell.Name, 'Impact') then
        gFunc.EquipSet(sets.Impact_Precast)
    elseif (spell.Skill == 'Enhancing Magic') then
        gFunc.EquipSet(sets.Enhancing_Precast);
        if string.match(spell.Name, 'Stoneskin') then
            gFunc.EquipSet(sets.Stoneskin_Precast);
        end
    elseif (spell.Skill == 'Healing Magic') then
        gFunc.EquipSet(sets.Cure_Precast);
    elseif (spell.Skill == 'Enfeebling Magic') then
        gFunc.EquipSet(sets.Precast)

    end

    gcinclude.CheckCancels();
end

profile.HandleMidcast = function()
    local weather = gData.GetEnvironment();
    local spell = gData.GetAction();
    local target = gData.GetActionTarget();
    local me = AshitaCore:GetMemoryManager():GetParty():GetMemberName(0);
    local player = gData.GetPlayer();

    if (spell.Skill == 'Enhancing Magic') then
        gFunc.EquipSet(sets.Duration_Enhancing);
        if (target.Name == me) then
            gFunc.EquipSet(sets.Self_Enhancing);
            if string.match(spell.Name, 'Barsleep')
                or string.match(spell.Name, 'Barpoison')
                or string.match(spell.Name, 'Barparalyze')
                or string.match(spell.Name, 'Barblind')
                or string.match(spell.Name, 'Barsilence')
                or string.match(spell.Name, 'Barpetrify')
                or string.match(spell.Name, 'Barvirus')
                or string.match(spell.Name, 'Baramnesia') then
                    gFunc.EquipSet(sets.Barstatus_Enhancing);
            end
        end

        if string.match(spell.Name, 'Phalanx') then
            gFunc.EquipSet(sets.Phalanx);
        elseif string.match(spell.Name, 'Aquaveil') then
            gFunc.EquipSet(sets.Aquaveil);
        elseif string.match(spell.Name, 'Stoneskin') then
            gFunc.EquipSet(sets.Stoneskin);
        elseif string.match(spell.Name, 'Temper') or string.match(spell.Name, 'Temper II') then
            gFunc.EquipSet(sets.Skill_Enhancing);

        elseif string.match(spell.Name, 'Refresh') then
            gFunc.EquipSet(sets.Refresh);
            if (target.Name == me) then
                gFunc.EquipSet(sets.Self_Refresh);
            end
        elseif string.match(spell.Name, 'Enfire'
                 or string.match(spell.Name, 'Enwater')
                 or string.match(spell.Name, 'Enaero')
                 or string.match(spell.Name, 'Enblizzard')
                 or string.match(spell.Name, 'Enthunder')
                 or string.match(spell.Name, 'Enstone')) then
            gFunc.EquipSet(sets.Skill_Enhancing);
        end
    elseif (spell.Skill == 'Healing Magic') then
        gFunc.EquipSet(sets.Cure);
        if (target.Name == me) then
            gFunc.EquipSet(sets.Self_Cure);
        end
        if (gcdisplay.GetToggle('DTSet') == true)  then
            gFunc.EquipSet(sets.Dt_Cure);
        end
        if string.match(spell.Name, 'Cursna') then
            gFunc.EquipSet(sets.Cursna);
        end
    elseif (spell.Skill == 'Elemental Magic') then
        gFunc.EquipSet(sets.Nuke);

        if (gcdisplay.GetToggle('NukeSet') == 'Macc') then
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
        end
        if string.match(spell.Name, 'Impact') then
            gFunc.EquipSet(sets.Impact);
        end
        if (player.MPP <= 40) then
            gFunc.EquipSet(sets.Mp_Body);
        end
    elseif (spell.Skill == 'Enfeebling Magic') then
        gFunc.EquipSet(sets.Enfeebling);
        if (gcdisplay.GetToggle('NukeSet') == 'Macc') then
            gFunc.EquipSet(sets.Enfeebling_ACC);
        end
        if string.match(spell.Name, 'Paralyze')
            or string.match(spell.Name, 'Paralyze II')
            or string.match(spell.Name, 'Slow')
            or string.match(spell.Name, 'Slow II')
            or string.match(spell.Name, 'Addle') then
                gFunc.EquipSet(sets.Enfeebling_Mind);
        elseif string.match(spell.Name, 'Poison')
            or string.match(spell.Name, 'Poison II') then
                gFunc.EquipSet(sets.Enfeebling_Int);
        elseif string.match(spell.Name, 'Frazzle II')
            or string.match(spell.Name, 'Dispel')
            or string.match(spell.Name, 'Dispelga') then
                gFunc.EquipSet(sets.Enfeebling_Pure_Macc);
        elseif string.match(spell.Name, 'Gravity')
            or string.match(spell.Name, 'Gravity II') then
                gFunc.EquipSet(sets.Gravity);
        elseif string.match(spell.Name, 'Distract')
            or string.match(spell.Name, 'Frazzle III')
            or string.match(spell.Name, 'Poison') then
                gFunc.EquipSet(sets.Enfeebling_Potency);
        elseif string.match(spell.Name, 'Inundation') then
            gFunc.EquipSet(sets.Inundation);
        elseif string.match(spell.Name, 'Sleep')
            or string.match(spell.Name, 'Bind')
            or string.match(spell.Name, 'Break')
            or string.match(spell.Name, 'Silence') then
                gFunc.EquipSet(sets.Enfeebling_Potency_Duration);
        elseif string.match(spell.Name, 'Dispelga') then
            gFunc.Equip('Main', 'Daybreak');
        end
    elseif (spell.Skill == 'Dark Magic') then
        gFunc.EquipSet(sets.Enfeebling_ACC); -- mostly MACC anyways
        if (string.match(spell.Name, 'Aspir') or string.match(spell.Name, 'Drain')) then
            gFunc.EquipSet(sets.Drain);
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

        local wsSets = {
            ['Chant du Cygne']   = 'Chant',
            ['Savage Blade']     = 'Savage',
            ['Sanguine Blade']   = 'Sanguine',
            ['Seraph Blade']     = 'Seraph',
            ['Red Lotus Blade']  = 'Red_Lotus_Aeolian',
            ['Aeolian Edge']     = 'Red_Lotus_Aeolian',
            ['Requiescat']       = 'Requiescat',
            ['Empyreal Arrow']   = 'Empyreal',
            ['Black Halo']       = 'BlackHalo',
            ['True Strike']      = 'Ws'
        }

        local name = ws and ws.Name
        local setName = wsSets[name] or 'ws'
        gFunc.EquipSet(setName .. '_' .. gcdisplay.GetCycle('MeleeSet'))

    end
end

return profile;
