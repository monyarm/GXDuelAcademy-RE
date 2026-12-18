# Card effect function names

Every function the card effect table (`card_effect_table`, card.json `effect`) points at, with the name it was given (applied 2026-12-18; sources in `src/{asm/func,c}/card_effects/<slot>/`).
Slot roles (from the readers and the cards that share each function):

| card.json key | offset | role | prefix |
|---|---|---|---|
| `handler` | +4 | resolves the effect | `Effect` |
| `can_target` | +12 | a valid target / field state exists (Raigeki: opponent has a monster) | `CanTarget` |
| `condition` | +16 | when it may activate (Mirror Force: attack declared; Pot of Greed: can draw) | `Condition` |
| `cost` | +20 | activation cost (discard 1, pay LP, tribute) | `Cost` |
| `select_target` | +24 | target selection (equip target, Graveyard card) | `SelectTarget` |

Single-card functions are named `<prefix><CardName>`; shared ones by what their cards have in common (`?` = low confidence, check the cards); functions only cut cards use are `<prefix>Cut<ordinal>` (likely card in the source comment, from its Konami id via YGOPRODeck).

## Shared functions (202)

| slot | current | proposed | cards |
|---|---|---|---|
| handler | `CardEffectHandlerAtkDefChange24cards` | `EffectDestroyTarget` | #5315; #6042; Blade Rabbit; Breaker the Magical Warrior; Dark Magician Knight; Dream Clown (+20) |
| handler | `CardEffectHandlerCommon33cards` | `EffectEquip` | #4078; #4658; #4877; #4878; #4888; #4890 (+54) |
| handler | `CardEffectHandlerDraw11cards` | `EffectUnion` | #5583; #5587; #5590; #5591; Des Dendle; Doitsu (+5) |
| handler | `CardEffectHandlerNoEffect` | `EffectPassive` | #4851; #4987; #4993; #5008; #5017; #5020 (+102) |
| handler | `CardSpecificEffectDispatcher` | `EffectRitualSummon` | Beastly Mirror Ritual; Black Illusion Ritual; Black Luster Ritual; Commencement Dance; Contract with the Abyss; Contract with the Dark Master (+18) |
| handler | `EffectDispatchCondition` | `EffectFusionFromGraveyard` | Dragon's Mirror; Miracle Fusion |
| handler | `EffectDispatchExecute` | `EffectFusionSummon` | #4867; Polymerization |
| handler | `F_08038BA0` | `EffectSearchDeck` | Fusion Sage; Iron Blacksmith Kotetsu; Reinforcement of the Army; Sangan; Terraforming; Toon Table of Contents (+1) |
| handler | `F_08038DD0` | `EffectDestroySpellTrapTarget` | #4090; Armed Ninja; Crimson Ninja; De-Spell; Trap Master |
| handler | `F_08038F70` | `EffectTributeForDamage` | Anti-Aircraft Flower; Cannon Soldier; Castle Gate; Catapult Turtle; Gravekeeper's Cannonholder; Man-Thro' Tro' (+4) |
| handler | `F_08039058` | `EffectGraveyardToHand` | Magician of Faith; Mask of Darkness; Monster Eye; Monster Reincarnation; Spell Reproduction; The Warrior Returning Alive |
| handler | `F_080390CC` | `EffectDiscardOnBattleDamage` | Mefist the Infernal General; Silpheed; Toon Gemini Elf; White Magical Hat |
| handler | `F_0803912C` | `EffectArrangeDeckTop` | Big Eye; Fruits of Kozaky's Studies |
| handler | `F_08039320` | `EffectDraw` | #4226; #4469; Airknight Parshath; Card of Sanctity; Chaos Greed; Corpse of Yata-Garasu (+6) |
| handler | `F_08039460` | `EffectBanishAfterBattle` | D. D. Assailant; D. D. Warrior Lady; D.D. Crazy Beast; Dimensional Warrior |
| handler | `F_08039C40` | `EffectEquipToDeckTopPaid ?` | Horn of Light; Malevolent Nuzzler; Rod of the Mind's Eye |
| handler | `F_08039DDC` | `EffectEquipToDeckTop ?` | Horn of the Unicorn; Sword of Deep-Seated |
| handler | `F_08039FF4` | `EffectFieldSpell` | A Legendary Ocean; Chorus of Sanctuary; Forest; Gaia Power; Luminous Spark; Molten Destruction (+10) |
| handler | `F_0803A140` | `EffectDestroyAllMonsters` | Dark Hole; Torrential Tribute |
| handler | `F_0803A20C` | `EffectGainLp` | Altar for Tribute; Blue Medicine; Burning Algae; Dian Keto the Cure Master; Goblin's Secret Remedy; Mooyan Curry (+7) |
| handler | `F_0803A48C` | `EffectBurn` | #4540; Atomic Firefly; Blasting the Ruins; Cemetary Bomb; Des Koala; Final Flame (+18) |
| handler | `F_0803A870` | `EffectNoAttacksForTurns` | Nightmare's Steelcage; Swords of Revealing Light |
| handler | `F_0803A93C` | `EffectBindMonster` | Nightmare Wheel; Ninjitsu Art of Decoy; Shadow Spell; Spellbinding Circle |
| handler | `F_0803AA58` | `EffectDestroyAtEndPhase ?` | Swordsman from a Foreign Land; Zone Eater |
| handler | `F_0803AAF8` | `EffectDestroyUpToTwo ?` | Blast Juggler; Mobius the Frost Monarch |
| handler | `F_0803AB5C` | `EffectFromFusionDeck` | Cyber-Stein; Gale Dogra |
| handler | `F_0803B424` | `EffectReturnToHand` | Compulsory Evacuation Device; Crass Clown; Gale Lizard; Gravekeeper's Guard; Hane-Hane; Kaiser Glider |
| handler | `F_0803B5F4` | `EffectReturnSeveralToHand` | Hade-Hane; Penguin Soldier |
| handler | `F_0803B820` | `EffectDestroyAllMatching` | Acid Rain; Breath of Light; Disarmament; Eradicating Aerosol; Eternal Draught; Eternal Rest (+7) |
| handler | `F_0803BB04` | `EffectDestroyOpponentSpellTraps` | Dark Magic Attack; Harpie's Feather Duster |
| handler | `F_0803BE9C` | `EffectAbsorbMonster` | Relinquished; Thousand-Eyes Restrict |
| handler | `F_0803C038` | `EffectAttachToAttacker` | Blast Sphere; Kiseitai |
| handler | `F_0803C168` | `EffectCoinTossDestroy` | Barrel Dragon; Blowback Dragon |
| handler | `F_0803C1D8` | `EffectSearchOnSummon ?` | Berfomet; Birdface; Senju of the Thousand Hands; Sonic Bird |
| handler | `F_0803C484` | `EffectLockCardType` | #5269; Imperial Order; Jinzo; Royal Decree; Spell Canceller |
| handler | `F_0803CA38` | `EffectChangePosition ?` | #4777; Ryu-Kishin Clown |
| handler | `F_0803CA6C` | `EffectGainAtk ?` | Emes the Infinity; Satellite Cannon |
| handler | `F_0803CC10` | `EffectEndBattlePhase` | Negate Attack; The Unhappy Maiden |
| handler | `F_0803D1B0` | `EffectDiceStatChange` | Graceful Dice; Skull Dice |
| handler | `F_0803D844` | `EffectDestroyOpponentMonsterByStat` | Fissure; Smashing Ground |
| handler | `F_0803DC04` | `EffectDestroySummoned` | Eatgaboon; House of Adhesive Tape; Trap Hole |
| handler | `F_0803DCE0` | `EffectSpecialSummonTarget` | Chimera the Flying Mythical Beast; D.D.M. - Different Dimension Master; Dark Flare Knight; Dedication through Light and Darkness; Dimension Distortion; Hero Signal (+8) |
| handler | `F_0803E0CC` | `EffectBanishFromGraveyard` | Disappear; Gravedigger Ghoul; Soul Release |
| handler | `F_0803E400` | `EffectTempStatBoost` | #5859; Castle Walls; Deal of Phantom; Overpowering Eye; Reinforcements; Rising Energy (+3) |
| handler | `F_0803E538` | `EffectReflectDestruction` | Anti Raigeki; Gryphon Wing; White Hole |
| handler | `F_0803E5EC` | `EffectNegateActivation` | #5263; #5441; A-Team: Trap Disposal Unit; Anti-Spell; Armor Break; Call of the Grave (+10) |
| handler | `F_0803EB98` | `EffectTakeControl` | #5035; Change of Heart; Reshef the Dark Being |
| handler | `F_0803EDEC` | `EffectReturnAttacker` | Kelbek; Wall of Illusion |
| handler | `F_0803EE78` | `EffectOnAttackDeclared` | Dark Mirror Force; Enchanted Javelin; Mask of Weakness; Mirror Force; Sakuretsu Armor |
| handler | `F_0803F13C` | `EffectDestroyAllSpellTraps` | Calamity of the Wicked; Gigantes; Heavy Storm |
| handler | `F_0803F268` | `EffectDestroyAllOfKind ?` | Final Destiny; Legendary Flame Lord; Spell Purification |
| handler | `F_0803F4A0` | `EffectDiscardFromOpponentHand` | Confiscation; Spiritual Water Art - Aoi; The Forceful Sentry |
| handler | `F_0803F8B4` | `EffectReturnSpellTrapsToHand` | Giant Trunade; Lady Ninja Yae |
| handler | `F_0803FD30` | `EffectRecruitOnDestroy` | Flying Kamakiri #1; Giant Rat; Howling Insect; Hyena; Masked Dragon; Mother Grizzly (+8) |
| handler | `F_08040080` | `EffectSummonCopies` | Bubonic Vermin; Giant Germ; Nimble Momonga; Troop Dragon |
| handler | `F_08040394` | `EffectShallowGrave ?` | #4923; The Shallow Grave |
| handler | `F_080405F4` | `EffectOnDamageTaken` | Attack and Receive; Numinous Healer |
| handler | `F_08040820` | `EffectDeclareType` | #4952; #5329; DNA Surgery; The Hunter with 7 Weapons |
| handler | `F_080408F4` | `EffectFlipAllAndDamage` | Ceasefire; The Spell Absorbing Life |
| handler | `F_08040AD8` | `EffectNobleman` | Nobleman of Crossout; Nobleman of Extermination |
| handler | `F_08040E30` | `EffectReviveBound` | Autonomous Action Unit; Battery Charger; Call of the Haunted; Fulfillment of the Contract; Miracle Restoring; Premature Burial (+3) |
| handler | `F_08041730` | `EffectSkipDraw` | Fenrir; Time Seal; Yata-Garasu |
| handler | `F_08041D08` | `EffectDestroyAndDamage` | Destruction Ring; Offerings to the Doomed; Ring of Destruction |
| handler | `F_08041E64` | `EffectGainLpOnBattleDamage` | Fushi No Tori; Sebek's Blessing |
| handler | `F_08042A30` | `EffectNegateAttackLp` | Draining Shield; Magic Cylinder |
| handler | `F_08042C54` | `EffectLimiterRemoval ?` | #5838; Limiter Removal |
| handler | `F_080430AC` | `EffectForgivingMaiden ?` | #5109; #5193; #5196; The Forgiving Maiden |
| handler | `F_08043364` | `EffectTributeForLp` | Amazon Archer; Hysteric Fairy |
| handler | `F_08043424` | `EffectStandbyLp` | Bowganian; Cure Mermaid; Dancing Fairy; Ebon Magician Curran; Lava Golem; Marie the Fallen One (+2) |
| handler | `F_08043EE8` | `EffectTrapMonster` | #5935; Embodiment of Apophis; Metal Reflect Slime; Red Gadget - Stronghold |
| handler | `F_08044354` | `EffectBanishOnBattleDamage` | Dark Blade the Dragon Knight; Kycoo the Ghost Destroyer |
| handler | `F_080448CC` | `EffectStandbyChangePosition` | Aqua Spirit; Garuda the Wind Spirit |
| handler | `F_080452EC` | `EffectDesertapir ?` | #5331; Desertapir |
| handler | `F_08045AA4` | `EffectSkipBattlePhase` | Frozen Soul; Great Long Nose |
| handler | `F_08045DBC` | `EffectTurnFaceDown` | 8-Claws Scorpion; Giant Axe Mummy; Moai Interceptor Cannons |
| handler | `F_08045E58` | `EffectFlipDestroy ?` | Medusa Worm; Swarm of Locusts; Swarm of Scarabs |
| handler | `F_080461B4` | `EffectSetFaceDown` | Book of Moon; Tsukuyomi |
| handler | `F_08046864` | `EffectStandbyCounter ?` | Balloon Lizard; Exodia Necross; Legendary Fiend |
| handler | `F_080472EC` | `EffectOnSummonedPair ?` | Decayed Commander; Vampire Orchis |
| handler | `F_08047B04` | `EffectSpellCounterTribute` | Skilled Dark Magician; Skilled White Magician |
| handler | `F_0804889C` | `EffectDestroyAllOpponentCards` | Des Croaking; Elemental Burst; Mega Ton Magical Cannon; Ojama Delta Hurricane!! |
| handler | `F_080489A4` | `EffectGraveyardToDeck` | Hidden Book of Spell; Ray of Hope |
| handler | `F_08048CC0` | `EffectShuffleSelfIntoDeck ?` | Outstanding Dog Marron; Roc from the Valley of Haze |
| handler | `F_08049D78` | `EffectOnBattleDestroy` | Absorbing Kid from the Sky; Elemental Hero Flame Wingman; Elemental Hero Shining Flare Wingman; Guardian Angel Joan; KA-2 Des Scissors; Needle Burrower |
| handler | `F_0804A520` | `EffectChangeAttribute` | DNA Transplant; Homunculus the Alchemic Being |
| handler | `F_0804A8D4` | `EffectDestroyDefenseMonster` | Disc Fighter; Drillroid |
| handler | `F_0804B4B8` | `EffectTrapToDeckTop` | Aswan Apparition; Nubian Guard |
| handler | `F_0804BFE4` | `EffectSphinxSummon` | Andro Sphinx; Sphinx Teleia |
| handler | `F_0804CB9C` | `EffectGadgetSearch` | Green Gadget; Red Gadget; Yellow Gadget |
| handler | `F_0804D3FC` | `EffectToTopOfDeck` | A Feather of the Phoenix; Back to Square One; Phoenix Wing Wind Blast; Spiritual Wind Art - Miyabi |
| handler | `F_0804D8BC` | `EffectGainAtkPerDestroyed` | Maji-Gire Panda; Millennium Scorpion |
| handler | `F_0804D9FC` | `EffectFlipReturnToHand` | Golem Sentry; Guardian Statue |
| handler | `F_0804E9A8` | `EffectRecoverFromGraveyard` | Fusion Recovery; Wroughtweiler |
| handler | `F_0804EA2C` | `EffectDrawOnDestroy` | Elemental Hero Bubbleman; Poison Draw Frog |
| can_target | `F_08029450` | `CanTargetTrapCard ?` | Hannibal Necromancer; Remove Trap |
| can_target | `F_0802955C` | `CanTargetTrap` | #4090; Crimson Ninja; Trap Master |
| can_target | `F_080295E4` | `CanTargetOpponentMonster` | #4647; #4736; #4746; #5035; Archlord Zerato; Barrel Dragon (+19) |
| can_target | `F_080296D0` | `CanTargetEquip` | #4078; #4658; #4877; #4878; #4888; #4890 (+58) |
| can_target | `F_0802A008` | `CanTargetEquipFromGraveyard ?` | Horn of Light; Horn of the Unicorn; Malevolent Nuzzler; Sword of Deep-Seated |
| can_target | `F_0802A038` | `CanTargetDefenseMonster ?` | Stop Defense; Tragedy |
| can_target | `F_0802A108` | `CanTargetSpell` | Armed Ninja; De-Spell |
| can_target | `F_0802A218` | `CanTargetAnyMonster` | #5099; #6042; Back to Square One; Black Luster Soldier - Envoy of the Beginning; Compulsory Evacuation Device; Dark Hole (+11) |
| can_target | `F_0802A25C` | `CanTargetMatchingMonster` | Acid Rain; Breath of Light; Eradicating Aerosol; Eternal Draught; Eternal Rest; Exile of the Wicked (+3) |
| can_target | `F_0802A3D4` | `CanTargetOpponentSpellTraps` | Dark Magic Attack; Harpie's Feather Duster; Lady Ninja Yae |
| can_target | `F_0802A540` | `CanTargetOpponentFaceUp` | #5001; Aqua Spirit; Copycat; Fissure; Garuda the Wind Spirit; Inferno Hammer (+3) |
| can_target | `F_0802A670` | `CanTargetSpellTrap` | Breaker the Magical Warrior; Calamity of the Wicked; Giant Trunade; Heavy Storm; Mobius the Frost Monarch; Mystical Space Typhoon |
| can_target | `F_0802A6F4` | `CanTargetAnyCard` | Final Destiny; Raigeki Break |
| can_target | `F_0802A750` | `CanTargetSnatchSteal ?` | #5222; Snatch Steal |
| can_target | `F_0802A7CC` | `CanTargetFaceUpMonster` | #4777; #5009; #5859; Castle Walls; Chaos Sorcerer; Deal of Phantom (+12) |
| can_target | `F_0802A98C` | `CanTargetOpponentSpellTrap ?` | #5246; Dust Tornado; Swarm of Locusts |
| can_target | `F_0802AC78` | `CanTargetSummonedMonster ?` | Assault on GHQ; D.D. Trap Hole; Desert Sunlight |
| can_target | `F_0802AE48` | `CanTargetSpecialSummoned` | Jowgen the Spiritualist; Special Hurricane |
| can_target | `F_0802B0F0` | `CanTargetOtherMonster ?` | Exiled Force; Legendary Flame Lord |
| can_target | `F_0802B294` | `CanTargetBattleDestroyer ?` | Kaiser Glider; Newdoria |
| can_target | `F_0802B38C` | `CanTargetOpponentFlip ?` | Golem Sentry; Guardian Statue; Medusa Worm; Swarm of Scarabs |
| can_target | `F_0802B408` | `CanTargetFaceUpForFaceDown ?` | #4902; Book of Moon; Tsukuyomi |
| can_target | `F_0802B564` | `CanTargetOpponentCards` | Blowback Dragon; Des Croaking; Elemental Burst; Mega Ton Magical Cannon; Ojama Delta Hurricane!!; XYZ-Dragon Cannon |
| can_target | `F_0802BCE4` | `CanTargetDarkMagician` | Dedication through Light and Darkness; Knight's Title |
| can_target | `F_0802C064` | `CanTargetDefensePosition` | Shield Crash; White Ninja |
| can_target | `F_0802C920` | `CanTargetOpponentCardToDeck ?` | Phoenix Wing Wind Blast; Spiritual Wind Art - Miyabi |
| can_target | `F_080619A8` | `CanTargetUnionHost` | #5583; #5587; #5590; #5591; Des Dendle; Doitsu (+6) |
| condition | `CardSpecificConditionCheck` | `ConditionRitual` | Beastly Mirror Ritual; Black Illusion Ritual; Black Luster Ritual; Commencement Dance; Contract with the Abyss; Contract with the Dark Master (+18) |
| condition | `EffectActivationGatekeeper` | `ConditionCanActivate ?` | Multiply; Ninjitsu Art of Transformation |
| condition | `EffectConditionDispatch` | `ConditionFusionFromGraveyard` | Dragon's Mirror; Miracle Fusion |
| condition | `EffectTargetingDispatch` | `ConditionFusion` | #4867; Polymerization; Power Bond |
| condition | `F_08030304` | `ConditionSendToGraveyard ?` | Emergency Provisions; Woodland Sprite |
| condition | `F_080317F8` | `ConditionOnSummon ?` | #5935; Decayed Commander; Don Turtle; Marauding Captain; Metal Reflect Slime; Red Gadget - Stronghold (+1) |
| condition | `F_08031824` | `ConditionCanDraw` | Corpse of Yata-Garasu; Dekoichi the Battlechanted Locomotive; Good Goblin Housekeeping; Graceful Charity; Jar of Greed; Molten Zombie (+7) |
| condition | `F_080318E4` | `ConditionDeckHasMatch ?` | Aswan Apparition; Dark Flare Knight; Dark Magician of Chaos; Emblem of Dragon Destroyer; Fusion Sage; Iron Blacksmith Kotetsu (+8) |
| condition | `F_0803196C` | `ConditionHasTribute ?` | #4268; #4889; Cannon Soldier; Catapult Turtle; Man-Thro' Tro'; Monster Gate (+2) |
| condition | `F_08031A0C` | `ConditionDeckHasFive ?` | Big Eye; Fruits of Kozaky's Studies |
| condition | `F_08031A34` | `ConditionEquipToDeckTop ?` | Horn of Light; Malevolent Nuzzler |
| condition | `F_08031C1C` | `ConditionPayLpFusionDeck ?` | Cyber-Stein; Gale Dogra; Magical Scientist; Monster Eye |
| condition | `F_08031EA4` | `ConditionAbsorb` | Relinquished; Thousand-Eyes Restrict |
| condition | `F_08031FD0` | `ConditionOncePerTurn ?` | #4435; Abare Ushioni; B.E.S. Crystal Core; Barrel Dragon; Blowback Dragon; Dark Master - Zorc (+4) |
| condition | `F_0803200C` | `ConditionSpellCounter ?` | Breaker the Magical Warrior; Hannibal Necromancer |
| condition | `F_080320BC` | `ConditionForcefulSentry ?` | #4848; #5546; The Forceful Sentry |
| condition | `F_08032470` | `ConditionOpponentSummon` | Eatgaboon; House of Adhesive Tape; Trap Hole |
| condition | `F_08032578` | `ConditionGraveyardHasMonster` | Call of the Haunted; Chimera the Flying Mythical Beast; Des Frog; Gravekeeper's Spy; Release Restraint; Soul Resurrection (+1) |
| condition | `F_08032640` | `ConditionOnActivation ?` | #4826; #5263; #5441; Anti Raigeki; Armor Break; Call of the Grave (+5) |
| condition | `F_08032CE4` | `ConditionHandNotEmpty ?` | #5152; #5729; Back to Square One; Elemental Hero Thunder Giant; Lightning Vortex; Malice Dispersion (+11) |
| condition | `F_08032E44` | `ConditionTakeControl` | #5035; Change of Heart |
| condition | `F_08032E74` | `ConditionSpellActivated ?` | Dark Paladin; Magic Jammer |
| condition | `F_08033010` | `ConditionAttackDeclared` | Calamity of the Wicked; Dark Mirror Force; Draining Shield; Enchanted Javelin; Magic Cylinder; Mask of Weakness (+4) |
| condition | `F_08033284` | `ConditionOpponentHandNotEmpty` | Confiscation; Delinquent Duo |
| condition | `F_080333D8` | `ConditionMonsterSentToGraveyard ?` | Attack and Receive; Michizure; Numinous Healer |
| condition | `F_08033890` | `ConditionFaceDownMonsters ?` | Ceasefire; The Spell Absorbing Life |
| condition | `F_08033944` | `ConditionPayLpRevive ?` | Autonomous Action Unit; Battery Charger; Fulfillment of the Contract; Premature Burial; Re-Fusion |
| condition | `F_080341C4` | `ConditionOpponentSets ?` | D.D. Trap Hole; Shadow of Eyes |
| condition | `F_080342EC` | `ConditionDarkMagicianOnField` | Dark Magic Attack; Thousand Knives |
| condition | `F_080343F4` | `ConditionForgivingMaiden ?` | #5193; #5196; The Forgiving Maiden |
| condition | `F_08034430` | `ConditionTwoTributes ?` | Amazon Archer; Hysteric Fairy |
| condition | `F_08034798` | `ConditionBattleDamage ?` | Dark Blade the Dragon Knight; Kycoo the Ghost Destroyer |
| condition | `F_08034B14` | `ConditionGraveyardHasTwoMonsters ?` | #6135; Dark Factory of Mass Production; Keldo |
| condition | `F_08034DB8` | `ConditionFaceUpMonster ?` | Book of Moon; Inferno Hammer; Tsukuyomi |
| condition | `F_08034DE8` | `ConditionTurnFaceDown` | 8-Claws Scorpion; Giant Axe Mummy; Moai Interceptor Cannons |
| condition | `F_08034E70` | `ConditionFlip ?` | Des Lacooda; Golem Sentry; Guardian Sphinx; Guardian Statue; Medusa Worm; Stealth Bird (+2) |
| condition | `F_08035290` | `ConditionPayLp ?` | #5535; Chaos Emperor Dragon - Envoy of the End; Final Countdown; System Down |
| condition | `F_080356B8` | `ConditionThreeSpellCounters` | Skilled Dark Magician; Skilled White Magician |
| condition | `F_08035E50` | `ConditionAltarForTribute ?` | Altar for Tribute; Ultimate Baseball Kid |
| condition | `F_08036428` | `ConditionDaedalus` | Levia-Dragon - Daedalus; Ocean Dragon Lord - Neo-Daedalus |
| condition | `F_08036508` | `ConditionTributeSummon ?` | Dedication through Light and Darkness; Knight's Title; Ultra Evolution Pill |
| condition | `F_08037314` | `ConditionDiscardAndGraveyard ?` | A Feather of the Phoenix; Monster Reincarnation |
| condition | `F_080383F4` | `ConditionSpellcasterOnField ?` | Fire Darts; Magical Explosion |
| condition | `F_08061A10` | `ConditionUnion` | #5583; #5587; #5590; #5591; Des Dendle; Doitsu (+5) |
| cost | `F_0802D338` | `CostTributeMonster` | #4268; #4889; Altar for Tribute; Anti-Aircraft Flower; Cannon Soldier; Castle Gate (+6) |
| cost | `F_0802D6EC` | `CostPayLp` | #5011; #5535; Autonomous Action Unit; Battery Charger; Chaos Emperor Dragon - Envoy of the End; Confiscation (+16) |
| cost | `F_0802D840` | `CostTributeSelf ?` | #5193; #5196; #5202; #5304; #5305; A-Team: Trap Disposal Unit (+10) |
| cost | `F_0802D9AC` | `CostRemoveSpellCounter` | Breaker the Magical Warrior; Hannibal Necromancer |
| cost | `F_0802DA7C` | `CostDiscardOne` | #4902; #5727; #5729; A Feather of the Phoenix; Back to Square One; Curse of Aging (+21) |
| cost | `F_0802DC74` | `CostMakiu ?` | #5099; Makiu |
| cost | `F_0802E380` | `CostRemoveSpellCounters` | Anti-Spell; Mega Ton Magical Cannon; Miracle Restoring |
| cost | `F_0802E564` | `CostSendUmiToGraveyard` | Levia-Dragon - Daedalus; Ocean Dragon Lord - Neo-Daedalus |
| cost | `F_0802E5E8` | `CostTributeNamed ?` | Dedication through Light and Darkness; Knight's Title; Ultra Evolution Pill |
| cost | `F_0802E8D4` | `CostSanctuary ?` | Archlord Zerato; Light of Judgment |
| cost | `F_0802EFAC` | `CostDiscardSpell` | D.D.M. - Different Dimension Master; Reshef the Dark Being |
| cost | `F_0802F4BC` | `CostTributeAttribute` | Spiritual Earth Art - Kurogane; Spiritual Fire Art - Kurenai; Spiritual Water Art - Aoi; Spiritual Wind Art - Miyabi |
| select_target | `F_08051758` | `SelectTargetGraveyardCard` | #4985; A Feather of the Phoenix; Autonomous Action Unit; Battery Charger; Call of the Haunted; Chimera the Flying Mythical Beast (+28) |
| select_target | `F_08051B90` | `SelectTargetTrap` | #4090; Crimson Ninja; Trap Master |
| select_target | `F_08051CF8` | `SelectTargetOpponentMonster` | #4736; #4746; Barrel Dragon; Blade Rabbit; Crass Clown; Dream Clown (+10) |
| select_target | `F_08051F10` | `SelectTargetEquip` | #4078; #4658; #4877; #4878; #4888; #4890 (+69) |
| select_target | `F_08052354` | `SelectTargetSpell` | Armed Ninja; De-Spell |
| select_target | `F_080525C8` | `SelectTargetFieldMonster` | #6042; Back to Square One; Compulsory Evacuation Device; Elemental Hero Thunder Giant; Exiled Force; Hane-Hane (+9) |
| select_target | `F_08052998` | `SelectTargetSeveralMonsters` | Hade-Hane; Penguin Soldier |
| select_target | `F_08052BE0` | `SelectTargetTakeControl` | #4647; #5035; #5222; Change of Heart; Reshef the Dark Being; Shadow Spell (+1) |
| select_target | `F_080531C4` | `SelectTargetTrapCard ?` | Hannibal Necromancer; Remove Trap |
| select_target | `F_080533F8` | `SelectTargetFaceUpMonster` | #4777; #5859; Castle Walls; Deal of Phantom; Reinforcements; Rising Energy (+4) |
| select_target | `F_08053678` | `SelectTargetSetFaceDown` | #4902; Book of Moon; Tsukuyomi |
| select_target | `F_08053850` | `SelectTargetSpellTrap` | Breaker the Magical Warrior; Mystical Space Typhoon |
| select_target | `F_080539FC` | `SelectTargetDeclareType` | #4952; #5329; DNA Surgery; The Hunter with 7 Weapons; Tribe-Infecting Virus |
| select_target | `F_08053C0C` | `SelectTargetAssaultOnGhq ?` | #5152; Assault on GHQ |
| select_target | `F_08053FF4` | `SelectTargetDestroyAndDamage` | #5261; Offerings to the Doomed; Ring of Destruction |
| select_target | `F_080545D8` | `SelectTargetEquipMask ?` | Mask of Brutality; Mask of the Accursed |
| select_target | `F_080548D0` | `SelectTargetTwoTributes ?` | Amazon Archer; Hysteric Fairy |
| select_target | `F_080558AC` | `SelectTargetKeldo ?` | #6135; Keldo |
| select_target | `F_08055A30` | `SelectTargetFlip ?` | Golem Sentry; Guardian Statue; Medusa Worm; Swarm of Scarabs |
| select_target | `F_08055FE8` | `SelectTargetAnyCard` | Dark Magician Knight; Raigeki Break |
| select_target | `F_08056084` | `SelectTargetDragonCannon` | Blowback Dragon; XY-Dragon Cannon; XYZ-Dragon Cannon; XZ-Tank Cannon; YZ-Tank Dragon |
| select_target | `F_08056514` | `SelectTargetGraveyardSpells` | Hidden Book of Spell; Ray of Hope |
| select_target | `F_08056BD8` | `SelectTargetAttribute` | DNA Transplant; Homunculus the Alchemic Being |
| select_target | `F_08058280` | `SelectTargetOpponentCardToDeck ?` | Phoenix Wing Wind Blast; Spiritual Wind Art - Miyabi |
| select_target | `F_08058410` | `SelectTargetRecover` | Fusion Recovery; Wroughtweiler |

## Single-card functions (532)

| slot | current | proposed | cards |
|---|---|---|---|
| handler | `F_0803869C` | `EffectTimeWizard` | Time Wizard |
| handler | `F_08039100` | `EffectTaintedWisdom` | Tainted Wisdom |
| handler | `F_080398C0` | `EffectPrincessOfTsurugi` | Princess of Tsurugi |
| handler | `F_08039A84` | `EffectAxeOfDespair` | Axe of Despair |
| handler | `F_08039E50` | `EffectElegantEgotist` | Elegant Egotist |
| handler | `F_08039F48` | `EffectStopDefense` | Stop Defense |
| handler | `F_0803A1B0` | `EffectRaigeki` | Raigeki |
| handler | `F_0803A9E8` | `EffectDarkPiercingLight` | Dark-Piercing Light |
| handler | `F_0803AD58` | `EffectThunderDragon` | Thunder Dragon |
| handler | `F_0803B024` | `EffectSinisterSerpent` | Sinister Serpent |
| handler | `F_0803B108` | `EffectCockroachKnight` | Cockroach Knight |
| handler | `F_0803B160` | `EffectNeedleBall` | Needle Ball |
| handler | `F_0803B2F4` | `EffectDragonSeeker` | Dragon Seeker |
| handler | `F_0803B40C` | `EffectTheBistroButcher` | The Bistro Butcher |
| handler | `F_0803B468` | `EffectNeedleWorm` | Needle Worm |
| handler | `F_0803B518` | `EffectMorphingJar` | Morphing Jar |
| handler | `F_0803BC28` | `EffectWidespreadRuin` | Widespread Ruin |
| handler | `F_0803C458` | `EffectGearGolemTheMovingFortress` | Gear Golem the Moving Fortress |
| handler | `F_0803C928` | `EffectInsectQueen` | Insect Queen |
| handler | `F_0803CAB8` | `EffectTheLastWarriorFromAnotherPlanet` | The Last Warrior from Another Planet |
| handler | `F_0803CB08` | `EffectCopycat` | Copycat |
| handler | `F_0803CC40` | `EffectMultiply` | Multiply |
| handler | `F_0803CF00` | `EffectGracefulCharity` | Graceful Charity |
| handler | `F_0803CF5C` | `EffectChainDestruction` | Chain Destruction |
| handler | `F_0803D2F0` | `EffectScapegoat` | Scapegoat |
| handler | `F_0803D3A8` | `EffectCardDestruction` | Card Destruction |
| handler | `F_0803D674` | `EffectDarkMagicCurtain` | Dark Magic Curtain |
| handler | `F_0803DC38` | `EffectRemoveTrap` | Remove Trap |
| handler | `F_0803DFE4` | `EffectPotOfGreed` | Pot of Greed |
| handler | `F_0803E458` | `EffectAncientTelescope` | Ancient Telescope |
| handler | `F_0803E9E0` | `EffectTheCheerfulCoffin` | The Cheerful Coffin |
| handler | `F_0803EB18` | `EffectCallOfTheDark` | Call of the Dark |
| handler | `F_0803EC48` | `EffectJustDesserts` | Just Desserts |
| handler | `F_0803EC88` | `EffectBlockAttack` | Block Attack |
| handler | `F_0803EE44` | `EffectWaboku` | Waboku |
| handler | `F_0803F234` | `EffectUpstartGoblin` | Upstart Goblin |
| handler | `F_0803F2E8` | `EffectSnatchSteal` | Snatch Steal |
| handler | `F_0803F6F4` | `EffectDelinquentDuo` | Delinquent Duo |
| handler | `F_0803F938` | `EffectPainfulChoice` | Painful Choice |
| handler | `F_0803FA8C` | `EffectCyberJar` | Cyber Jar |
| handler | `F_0803FFF4` | `EffectKarateMan` | Karate Man |
| handler | `F_08040700` | `EffectMinorGoblinOfficial` | Minor Goblin Official |
| handler | `F_08040760` | `EffectGamble` | Gamble |
| handler | `F_0804087C` | `EffectBackupSoldier` | Backup Soldier |
| handler | `F_08041104` | `EffectInspection` | Inspection |
| handler | `F_080412D4` | `EffectMorphingJar2` | Morphing Jar #2 |
| handler | `F_08041778` | `EffectGiftOfTheMysticalElf` | Gift of The Mystical Elf |
| handler | `F_080417D8` | `EffectDustTornado` | Dust Tornado |
| handler | `F_08041AC4` | `EffectSolomonsLawbook` | Solomon's Lawbook |
| handler | `F_08041BD0` | `EffectValkyrionTheMagnaWarrior` | Valkyrion the Magna Warrior |
| handler | `F_08041FD4` | `EffectKryuel` | Kryuel |
| handler | `F_08042044` | `EffectInjectionFairyLily` | Injection Fairy Lily |
| handler | `F_08042078` | `EffectSlateWarrior` | Slate Warrior |
| handler | `F_08042598` | `EffectMaskOfDispel` | Mask of Dispel |
| handler | `F_0804268C` | `EffectMaskOfTheAccursed` | Mask of the Accursed |
| handler | `F_08042724` | `EffectFairyBox` | Fairy Box |
| handler | `F_080427EC` | `EffectMultiplicationOfAnts` | Multiplication of Ants |
| handler | `F_080429A8` | `EffectCardOfSafeReturn` | Card of Safe Return |
| handler | `F_08042BDC` | `EffectBurningLand` | Burning Land |
| handler | `F_08042E4C` | `EffectShadowOfEyes` | Shadow of Eyes |
| handler | `F_08042E7C` | `Effect4StarredLadybugOfDoom` | 4-Starred Ladybug of Doom |
| handler | `F_08042FE4` | `EffectGroundCollapse` | Ground Collapse |
| handler | `F_08043234` | `EffectTheUnfriendlyAmazon` | The Unfriendly Amazon |
| handler | `F_08043974` | `EffectLightningVortex` | Lightning Vortex |
| handler | `F_08043A9C` | `EffectDestinyBoard` | Destiny Board |
| handler | `F_08043CAC` | `EffectDarkSage` | Dark Sage |
| handler | `F_08043E08` | `EffectCathedralOfNobles` | Cathedral of Nobles |
| handler | `F_08044054` | `EffectFoolishBurial` | Foolish Burial |
| handler | `F_080441CC` | `EffectMakiu` | Makiu |
| handler | `F_080442D4` | `EffectJowgenTheSpiritualist` | Jowgen the Spiritualist |
| handler | `F_0804455C` | `EffectSummonerOfIllusions` | Summoner of Illusions |
| handler | `F_08044704` | `EffectBazooTheSoulEater` | Bazoo the Soul-Eater |
| handler | `F_08044A40` | `EffectGilasaurus` | Gilasaurus |
| handler | `F_08044B44` | `EffectSupply` | Supply |
| handler | `F_08044CC0` | `EffectGraverobbersRetribution` | Graverobber's Retribution |
| handler | `F_08044DEC` | `EffectBlindDestruction` | Blind Destruction |
| handler | `F_08044F24` | `EffectFusionGate` | Fusion Gate |
| handler | `F_08044F48` | `EffectMiracleDig` | Miracle Dig |
| handler | `F_0804504C` | `EffectEnchantedArrow` | Enchanted Arrow |
| handler | `F_080450E8` | `EffectByserShock` | Byser Shock |
| handler | `F_08045200` | `EffectThrowstoneUnit` | Throwstone Unit |
| handler | `F_08045298` | `EffectMaraudingCaptain` | Marauding Captain |
| handler | `F_0804538C` | `EffectGrayWing` | Gray Wing |
| handler | `F_080453B8` | `EffectBurstBreath` | Burst Breath |
| handler | `F_08045464` | `EffectEmergencyProvisions` | Emergency Provisions |
| handler | `F_08045494` | `EffectKeldo` | Keldo |
| handler | `F_080454F0` | `EffectDesFeralImp` | Des Feral Imp |
| handler | `F_08045570` | `EffectReversalOfGraves` | Reversal of Graves |
| handler | `F_080456D4` | `EffectAgido` | Agido |
| handler | `F_0804587C` | `EffectFiberJar` | Fiber Jar |
| handler | `F_08045A50` | `EffectYamataDragon` | Yamata Dragon |
| handler | `F_08045AC4` | `EffectHinoKaguTsuchi` | Hino-Kagu-Tsuchi |
| handler | `F_08045AEC` | `EffectBottomlessTrapHole` | Bottomless Trap Hole |
| handler | `F_08045B5C` | `EffectFiendComedian` | Fiend Comedian |
| handler | `F_08045CA8` | `EffectSasukeSamurai` | Sasuke Samurai |
| handler | `F_08045D44` | `EffectDarkDustSpirit` | Dark Dust Spirit |
| handler | `F_08045E98` | `EffectGuardianSphinx` | Guardian Sphinx |
| handler | `F_08045F38` | `EffectDiceJar` | Dice Jar |
| handler | `F_08046008` | `EffectDonZaloog` | Don Zaloog |
| handler | `F_0804606C` | `EffectDesLacooda` | Des Lacooda |
| handler | `F_08046174` | `EffectBookOfTaiyou` | Book of Taiyou |
| handler | `F_080462BC` | `EffectBottomlessShiftingSand` | Bottomless Shifting Sand |
| handler | `F_08046690` | `EffectStatueOfTheWicked` | Statue of the Wicked |
| handler | `F_080466E0` | `EffectNeedleWall` | Needle Wall |
| handler | `F_08046824` | `EffectRecklessGreed` | Reckless Greed |
| handler | `F_08046920` | `EffectGravekeepersSpy` | Gravekeeper's Spy |
| handler | `F_08046A20` | `EffectYomiShip` | Yomi Ship |
| handler | `F_08046AD8` | `EffectCobraJar` | Cobra Jar |
| handler | `F_08046BEC` | `EffectDarkSnakeSyndrome` | Dark Snake Syndrome |
| handler | `F_08046DDC` | `EffectMetamorphosis` | Metamorphosis |
| handler | `F_08047040` | `EffectCurseOfAging` | Curse of Aging |
| handler | `F_08047170` | `EffectNonAggressionArea` | Non Aggression Area |
| handler | `F_080471AC` | `EffectKingsKnight` | King's Knight |
| handler | `F_080474C8` | `EffectPaladinOfWhiteDragon` | Paladin of White Dragon |
| handler | `F_080476F0` | `EffectPoisonOfTheOldMan` | Poison of the Old Man |
| handler | `F_0804774C` | `EffectWaveMotionCannon` | Wave-Motion Cannon |
| handler | `F_08047938` | `EffectHugeRevolution` | Huge Revolution |
| handler | `F_08047A1C` | `EffectThunderOfRuler` | Thunder of Ruler |
| handler | `F_08047A54` | `EffectMeteorain` | Meteorain |
| handler | `F_08047A8C` | `EffectSecretBarrel` | Secret Barrel |
| handler | `F_08047CD0` | `EffectApprenticeMagician` | Apprentice Magician |
| handler | `F_08047F1C` | `EffectMagicalPlantMandragola` | Magical Plant Mandragola |
| handler | `F_08047F84` | `EffectMagicalScientist` | Magical Scientist |
| handler | `F_08048110` | `EffectArmorExe` | Armor Exe |
| handler | `F_080482E8` | `EffectTribeInfectingVirus` | Tribe-Infecting Virus |
| handler | `F_0804838C` | `EffectPitchBlackPowerStone` | Pitch-Black Power Stone |
| handler | `F_080485F0` | `EffectMassDriver` | Mass Driver |
| handler | `F_0804865C` | `EffectSenriEye` | Senri Eye |
| handler | `F_080486E8` | `EffectEmblemOfDragonDestroyer` | Emblem of Dragon Destroyer |
| handler | `F_08048910` | `EffectExhaustingSpell` | Exhausting Spell |
| handler | `F_08048A40` | `EffectGranadora` | Granadora |
| handler | `F_08048A80` | `EffectShinatoKingOfAHigherPlane` | Shinato, King of a Higher Plane |
| handler | `F_08048ABC` | `EffectContractWithExodia` | Contract with Exodia |
| handler | `F_08048B98` | `EffectTokenThanksgiving` | Token Thanksgiving |
| handler | `F_08048C2C` | `EffectOjamaTrio` | Ojama Trio |
| handler | `F_08048DC0` | `EffectDarkMasterZorc` | Dark Master - Zorc |
| handler | `F_08048F80` | `EffectFinalCountdown` | Final Countdown |
| handler | `F_08048FB4` | `EffectSasukeSamurai3` | Sasuke Samurai #3 |
| handler | `F_08048FF8` | `EffectWitchDoctorOfChaos` | Witch Doctor of Chaos |
| handler | `F_08049058` | `EffectChaosSorcerer` | Chaos Sorcerer |
| handler | `F_080490C4` | `EffectBlackLusterSoldierEnvoyOfTheBeginning` | Black Luster Soldier - Envoy of the Beginning |
| handler | `F_0804918C` | `EffectHeartOfTheUnderdog` | Heart of the Underdog |
| handler | `F_0804923C` | `EffectChaosEnd` | Chaos End |
| handler | `F_080492B8` | `EffectRecycle` | Recycle |
| handler | `F_0804942C` | `EffectPrimalSeed` | Primal Seed |
| handler | `F_080494BC` | `EffectThunderCrash` | Thunder Crash |
| handler | `F_0804952C` | `EffectReload` | Reload |
| handler | `F_08049680` | `EffectChainDisappearance` | Chain Disappearance |
| handler | `F_080498BC` | `EffectZeroGravity` | Zero Gravity |
| handler | `F_08049944` | `EffectChaosEmperorDragonEnvoyOfTheEnd` | Chaos Emperor Dragon - Envoy of the End |
| handler | `F_08049A70` | `EffectDarkMagicianOfChaos` | Dark Magician of Chaos |
| handler | `F_08049B04` | `EffectStealthBird` | Stealth Bird |
| handler | `F_08049B44` | `EffectDonTurtle` | Don Turtle |
| handler | `F_08049D0C` | `EffectLeviaDragonDaedalus` | Levia-Dragon - Daedalus |
| handler | `F_08049EB0` | `EffectManjuOfTheTenThousandHands` | Manju of the Ten Thousand Hands |
| handler | `F_0804A05C` | `EffectGryphonsFeatherDuster` | Gryphon's Feather Duster |
| handler | `F_0804A0EC` | `EffectStrayLambs` | Stray Lambs |
| handler | `F_0804A1A4` | `EffectSalvage` | Salvage |
| handler | `F_0804A228` | `EffectAHeroEmerges` | A Hero Emerges |
| handler | `F_0804A4A4` | `EffectSelfDestructButton` | Self-Destruct Button |
| handler | `F_0804A598` | `EffectInfernoHammer` | Inferno Hammer |
| handler | `F_0804A71C` | `EffectDangerousMachineTYPE6` | Dangerous Machine TYPE-6 |
| handler | `F_0804A96C` | `EffectArchlordZerato` | Archlord Zerato |
| handler | `F_0804AA54` | `EffectBurstStreamOfDestruction` | Burst Stream of Destruction |
| handler | `F_0804AAD8` | `EffectMonsterGate` | Monster Gate |
| handler | `F_0804AD1C` | `EffectEarthquake` | Earthquake |
| handler | `F_0804ADAC` | `EffectLightOfJudgment` | Light of Judgment |
| handler | `F_0804AEC8` | `EffectSolarRay` | Solar Ray |
| handler | `F_0804AF2C` | `EffectNinjitsuArtOfTransformation` | Ninjitsu Art of Transformation |
| handler | `F_0804B09C` | `EffectBeckoningLight` | Beckoning Light |
| handler | `F_0804B268` | `EffectReturnZombie` | Return Zombie |
| handler | `F_0804B2E8` | `EffectSpiritOfThePharaoh` | Spirit of the Pharaoh |
| handler | `F_0804B610` | `EffectSandGambler` | Sand Gambler |
| handler | `F_0804B700` | `EffectOrderToCharge` | Order to Charge |
| handler | `F_0804B7E8` | `EffectSoulReversal` | Soul Reversal |
| handler | `F_0804B850` | `Effect7` | 7 |
| handler | `F_0804B978` | `EffectTheLawOfTheNormal` | The Law of the Normal |
| handler | `F_0804BA74` | `EffectTheFirstSarcophagus` | The First Sarcophagus |
| handler | `F_0804BEC8` | `EffectDesertSunlight` | Desert Sunlight |
| handler | `F_0804BF5C` | `EffectLabyrinthOfNightmare` | Labyrinth of Nightmare |
| handler | `F_0804C0B4` | `EffectTheinenTheGreatSphinx` | Theinen the Great Sphinx |
| handler | `F_0804C320` | `EffectInfernoTempest` | Inferno Tempest |
| handler | `F_0804C574` | `EffectRedEyesBChick` | Red-Eyes B. Chick |
| handler | `F_0804C65C` | `EffectNinjaGrandmasterSasuke` | Ninja Grandmaster Sasuke |
| handler | `F_0804C6F8` | `EffectOjamaKing` | Ojama King |
| handler | `F_0804C7C0` | `EffectDarkFactoryOfMassProduction` | Dark Factory of Mass Production |
| handler | `F_0804C808` | `EffectHammerShot` | Hammer Shot |
| handler | `F_0804C984` | `EffectMindWipe` | Mind Wipe |
| handler | `F_0804CA1C` | `EffectInfernoFireBlast` | Inferno Fire Blast |
| handler | `F_0804CAE0` | `EffectHeavySlump` | Heavy Slump |
| handler | `F_0804CDB4` | `EffectTrickysMagic4` | Tricky's Magic 4 |
| handler | `F_0804CE64` | `EffectTheCreator` | The Creator |
| handler | `F_0804CF58` | `EffectTheCreatorIncarnate` | The Creator Incarnate |
| handler | `F_0804D030` | `EffectSasukeSamurai4` | Sasuke Samurai #4 |
| handler | `F_0804D094` | `EffectHarpieLady3` | Harpie Lady 3 |
| handler | `F_0804D124` | `EffectThestalosTheFirestormMonarch` | Thestalos the Firestorm Monarch |
| handler | `F_0804D1E8` | `EffectDekoichiTheBattlechantedLocomotive` | Dekoichi the Battlechanted Locomotive |
| handler | `F_0804D29C` | `EffectMokeyMokeyKing` | Mokey Mokey King |
| handler | `F_0804D3D8` | `EffectHarpiesHuntingGround` | Harpies' Hunting Ground |
| handler | `F_0804D4F8` | `EffectFuhRinKaZan` | Fuh-Rin-Ka-Zan |
| handler | `F_0804D948` | `EffectMechaDogMarron` | Mecha-Dog Marron |
| handler | `F_0804D984` | `EffectBlastMagician` | Blast Magician |
| handler | `F_0804DA3C` | `EffectAbareUshioni` | Abare Ushioni |
| handler | `F_0804DABC` | `EffectGatlingDragon` | Gatling Dragon |
| handler | `F_0804DCD8` | `EffectSpiralSpearStrike` | Spiral Spear Strike |
| handler | `F_0804DD4C` | `EffectTheBigMarchOfAnimals` | The Big March of Animals |
| handler | `F_0804DDC0` | `EffectThreateningRoar` | Threatening Roar |
| handler | `F_0804DDF4` | `EffectGoodGoblinHousekeeping` | Good Goblin Housekeeping |
| handler | `F_0804DFAC` | `EffectAssaultOnGHQ` | Assault on GHQ |
| handler | `F_0804E074` | `EffectDDDynamite` | D.D. Dynamite |
| handler | `F_0804E328` | `EffectKaibaman` | Kaibaman |
| handler | `F_0804E404` | `EffectWingedKuriboh` | Winged Kuriboh |
| handler | `F_0804E438` | `EffectKingOfTheSkullServants` | King of the Skull Servants |
| handler | `F_0804E490` | `EffectElementalHeroThunderGiant` | Elemental Hero Thunder Giant |
| handler | `F_0804E4DC` | `EffectKaminoteBlow` | Kaminote Blow |
| handler | `F_0804E520` | `EffectMinefieldEruption` | Minefield Eruption |
| handler | `F_0804E5A8` | `EffectMispolymerization` | Mispolymerization |
| handler | `F_0804E664` | `EffectRockBombardment` | Rock Bombardment |
| handler | `F_0804E6A0` | `EffectTokenFeastevil` | Token Feastevil |
| handler | `F_0804E738` | `EffectOceanDragonLordNeoDaedalus` | Ocean Dragon Lord - Neo-Daedalus |
| handler | `F_0804E824` | `EffectPatroid` | Patroid |
| handler | `F_0804EB18` | `EffectPowerBond` | Power Bond |
| handler | `F_0804EC3C` | `EffectWingedKuribohLV10` | Winged Kuriboh LV10 |
| handler | `F_0804ECF0` | `EffectTranscendentWings` | Transcendent Wings |
| handler | `F_0804EE78` | `EffectBubbleShuffle` | Bubble Shuffle |
| handler | `F_0804F0EC` | `EffectSparkGun` | Spark Gun |
| handler | `F_0804F194` | `EffectBESCrystalCore` | B.E.S. Crystal Core |
| handler | `F_0804F1D0` | `EffectProtectiveSoulAilin` | Protective Soul Ailin |
| handler | `F_0804F24C` | `EffectDesFrog` | Des Frog |
| handler | `F_0804F460` | `EffectTADPOLE` | T.A.D.P.O.L.E. |
| handler | `F_0804F60C` | `EffectPotOfGenerosity` | Pot of Generosity |
| handler | `F_0804F714` | `EffectSystemDown` | System Down |
| handler | `F_0804F80C` | `EffectFireDarts` | Fire Darts |
| handler | `F_0804F8D4` | `EffectARivalAppears` | A Rival Appears! |
| handler | `F_0804F9B8` | `EffectDDTrapHole` | D.D. Trap Hole |
| handler | `F_0804FA94` | `EffectConscription` | Conscription |
| can_target | `F_0802A098` | `CanTargetBlastJuggler` | Blast Juggler |
| can_target | `F_0802A1B8` | `CanTargetDragonSeeker` | Dragon Seeker |
| can_target | `F_0802A4B8` | `CanTargetMultiply` | Multiply |
| can_target | `F_0802A5A0` | `CanTargetCallOfTheDark` | Call of the Dark |
| can_target | `F_0802A608` | `CanTargetBlockAttack` | Block Attack |
| can_target | `F_0802A8DC` | `CanTargetNoblemanOfCrossout` | Nobleman of Crossout |
| can_target | `F_0802A92C` | `CanTargetNoblemanOfExtermination` | Nobleman of Extermination |
| can_target | `F_0802A9EC` | `CanTargetWoodlandSprite` | Woodland Sprite |
| can_target | `F_0802AABC` | `CanTargetMaskOfDispel` | Mask of Dispel |
| can_target | `F_0802AB4C` | `CanTargetMaskOfTheAccursed` | Mask of the Accursed |
| can_target | `F_0802AB7C` | `CanTargetMaskOfBrutality` | Mask of Brutality |
| can_target | `F_0802ABAC` | `CanTargetMultiplicationOfAnts` | Multiplication of Ants |
| can_target | `F_0802ACD8` | `CanTarget4StarredLadybugOfDoom` | 4-Starred Ladybug of Doom |
| can_target | `F_0802ADA4` | `CanTargetMakiu` | Makiu |
| can_target | `F_0802AEB4` | `CanTargetEnchantedArrow` | Enchanted Arrow |
| can_target | `F_0802AF98` | `CanTargetThrowstoneUnit` | Throwstone Unit |
| can_target | `F_0802B1A4` | `CanTargetBurstBreath` | Burst Breath |
| can_target | `F_0802B20C` | `CanTargetEmergencyProvisions` | Emergency Provisions |
| can_target | `F_0802B2E4` | `CanTargetDesFeralImp` | Des Feral Imp |
| can_target | `F_0802B334` | `CanTargetDarkDustSpirit` | Dark Dust Spirit |
| can_target | `F_0802B3B8` | `CanTargetBookOfTaiyou` | Book of Taiyou |
| can_target | `F_0802B46C` | `CanTargetGravekeepersCannonholder` | Gravekeeper's Cannonholder |
| can_target | `F_0802B4F4` | `CanTargetXYDragonCannon` | XY-Dragon Cannon |
| can_target | `F_0802B5D0` | `CanTargetHugeRevolution` | Huge Revolution |
| can_target | `F_0802B640` | `CanTargetSecretBarrel` | Secret Barrel |
| can_target | `F_0802B6D4` | `CanTargetXZTankCannon` | XZ-Tank Cannon |
| can_target | `F_0802B744` | `CanTargetYZTankDragon` | YZ-Tank Dragon |
| can_target | `F_0802B7B0` | `CanTargetApprenticeMagician` | Apprentice Magician |
| can_target | `F_0802B834` | `CanTargetMagicalPlantMandragola` | Magical Plant Mandragola |
| can_target | `F_0802B8A4` | `CanTargetTribeInfectingVirus` | Tribe-Infecting Virus |
| can_target | `F_0802B8F0` | `CanTargetPitchBlackPowerStone` | Pitch-Black Power Stone |
| can_target | `F_0802B96C` | `CanTargetExhaustingSpell` | Exhausting Spell |
| can_target | `F_0802B9C8` | `CanTargetDisarmament` | Disarmament |
| can_target | `F_0802BA2C` | `CanTargetWitchDoctorOfChaos` | Witch Doctor of Chaos |
| can_target | `F_0802BA8C` | `CanTargetChaosEnd` | Chaos End |
| can_target | `F_0802BB30` | `CanTargetThunderCrash` | Thunder Crash |
| can_target | `F_0802BB88` | `CanTargetAntiAircraftFlower` | Anti-Aircraft Flower |
| can_target | `F_0802BBF8` | `CanTargetGryphonsFeatherDuster` | Gryphon's Feather Duster |
| can_target | `F_0802BC90` | `CanTargetDarkMagicianKnight` | Dark Magician Knight |
| can_target | `F_0802BDF0` | `CanTargetUltraEvolutionPill` | Ultra Evolution Pill |
| can_target | `F_0802BE6C` | `CanTargetDestructionRing` | Destruction Ring |
| can_target | `F_0802BEC0` | `CanTargetLightOfJudgment` | Light of Judgment |
| can_target | `F_0802BF30` | `CanTargetSolarRay` | Solar Ray |
| can_target | `F_0802BFA0` | `CanTargetNinjitsuArtOfTransformation` | Ninjitsu Art of Transformation |
| can_target | `F_0802C0C0` | `CanTargetDesertapir` | Desertapir |
| can_target | `F_0802C13C` | `CanTargetOrderToCharge` | Order to Charge |
| can_target | `F_0802C1F4` | `CanTargetTheLawOfTheNormal` | The Law of the Normal |
| can_target | `F_0802C2B8` | `CanTargetUltimateBaseballKid` | Ultimate Baseball Kid |
| can_target | `F_0802C354` | `CanTargetDarkFactoryOfMassProduction` | Dark Factory of Mass Production |
| can_target | `F_0802C3E0` | `CanTargetInfernoFireBlast` | Inferno Fire Blast |
| can_target | `F_0802C464` | `CanTargetNinjitsuArtOfDecoy` | Ninjitsu Art of Decoy |
| can_target | `F_0802C508` | `CanTargetTrickysMagic4` | Tricky's Magic 4 |
| can_target | `F_0802C5E0` | `CanTargetHarpiesHuntingGround` | Harpies' Hunting Ground |
| can_target | `F_0802C610` | `CanTargetMaliceDispersion` | Malice Dispersion |
| can_target | `F_0802C680` | `CanTargetSpellPurification` | Spell Purification |
| can_target | `F_0802C708` | `CanTargetCastleGate` | Castle Gate |
| can_target | `F_0802C788` | `CanTargetGranmargTheRockMonarch` | Granmarg the Rock Monarch |
| can_target | `F_0802C808` | `CanTargetBlastMagician` | Blast Magician |
| can_target | `F_0802C898` | `CanTargetReleaseRestraint` | Release Restraint |
| can_target | `F_0802CA34` | `CanTargetTheBigMarchOfAnimals` | The Big March of Animals |
| can_target | `F_0802CAAC` | `CanTargetOverpoweringEye` | Overpowering Eye |
| can_target | `F_0802CB20` | `CanTargetKingOfTheSkullServants` | King of the Skull Servants |
| can_target | `F_0802CB88` | `CanTargetElementalHeroThunderGiant` | Elemental Hero Thunder Giant |
| can_target | `F_0802CC50` | `CanTargetMinefieldEruption` | Minefield Eruption |
| can_target | `F_0802CCD4` | `CanTargetPatroid` | Patroid |
| can_target | `F_0802CD48` | `CanTargetWingedKuribohLV10` | Winged Kuriboh LV10 |
| can_target | `F_0802CDB4` | `CanTargetTranscendentWings` | Transcendent Wings |
| can_target | `F_0802CE3C` | `CanTargetSparkGun` | Spark Gun |
| can_target | `F_0802CED0` | `CanTargetBESCrystalCore` | B.E.S. Crystal Core |
| can_target | `F_0802CF44` | `CanTargetSystemDown` | System Down |
| can_target | `F_0802CFE4` | `CanTargetARivalAppears` | A Rival Appears! |
| condition | `F_080317C4` | `ConditionExiledForce` | Exiled Force |
| condition | `F_080318A8` | `ConditionTimeWizard` | Time Wizard |
| condition | `F_08031A6C` | `ConditionElegantEgotist` | Elegant Egotist |
| condition | `F_08031B24` | `ConditionDarkPiercingLight` | Dark-Piercing Light |
| condition | `F_08031B84` | `ConditionBlastJuggler` | Blast Juggler |
| condition | `F_08031D48` | `ConditionThunderDragon` | Thunder Dragon |
| condition | `F_08032048` | `ConditionGearGolemTheMovingFortress` | Gear Golem the Moving Fortress |
| condition | `F_0803209C` | `ConditionToonWorld` | Toon World |
| condition | `F_080321F0` | `ConditionChainDestruction` | Chain Destruction |
| condition | `F_08032250` | `ConditionGracefulDice` | Graceful Dice |
| condition | `F_08032270` | `ConditionSkullDice` | Skull Dice |
| condition | `F_08032294` | `ConditionScapegoat` | Scapegoat |
| condition | `F_080322F4` | `ConditionCardDestruction` | Card Destruction |
| condition | `F_0803239C` | `ConditionTragedy` | Tragedy |
| condition | `F_0803240C` | `ConditionDarkMagicCurtain` | Dark Magic Curtain |
| condition | `F_080325D0` | `ConditionMonsterReborn` | Monster Reborn |
| condition | `F_08032614` | `ConditionGravediggerGhoul` | Gravedigger Ghoul |
| condition | `F_08032D64` | `ConditionSoulRelease` | Soul Release |
| condition | `F_08032DA4` | `ConditionTheCheerfulCoffin` | The Cheerful Coffin |
| condition | `F_08032F3C` | `ConditionSevenToolsOfTheBandit` | Seven Tools of the Bandit |
| condition | `F_08032FB8` | `ConditionRestructerRevolution` | Restructer Revolution |
| condition | `F_08032FE8` | `ConditionWaboku` | Waboku |
| condition | `F_080331C8` | `ConditionFinalDestiny` | Final Destiny |
| condition | `F_08033254` | `ConditionSnatchSteal` | Snatch Steal |
| condition | `F_08033370` | `ConditionPainfulChoice` | Painful Choice |
| condition | `F_08033398` | `ConditionKarateMan` | Karate Man |
| condition | `F_08033710` | `ConditionMinorGoblinOfficial` | Minor Goblin Official |
| condition | `F_08033760` | `ConditionGamble` | Gamble |
| condition | `F_080337C8` | `ConditionBackupSoldier` | Backup Soldier |
| condition | `F_08033908` | `ConditionTheShallowGrave` | The Shallow Grave |
| condition | `F_08033A04` | `ConditionInspection` | Inspection |
| condition | `F_08033CD0` | `ConditionValkyrionTheMagnaWarrior` | Valkyrion the Magna Warrior |
| condition | `F_08033D10` | `ConditionSebeksBlessing` | Sebek's Blessing |
| condition | `F_08033E00` | `ConditionInjectionFairyLily` | Injection Fairy Lily |
| condition | `F_08034104` | `ConditionMultiplicationOfAnts` | Multiplication of Ants |
| condition | `F_08034378` | `ConditionGroundCollapse` | Ground Collapse |
| condition | `F_08034458` | `ConditionLadyAssailantOfFlames` | Lady Assailant of Flames |
| condition | `F_08034480` | `ConditionFireSorcerer` | Fire Sorcerer |
| condition | `F_080344EC` | `ConditionMeteorOfDestruction` | Meteor of Destruction |
| condition | `F_08034568` | `ConditionCathedralOfNobles` | Cathedral of Nobles |
| condition | `F_080346A8` | `ConditionEmbodimentOfApophis` | Embodiment of Apophis |
| condition | `F_08034718` | `ConditionFoolishBurial` | Foolish Burial |
| condition | `F_08034750` | `ConditionMakiu` | Makiu |
| condition | `F_08034770` | `ConditionJowgenTheSpiritualist` | Jowgen the Spiritualist |
| condition | `F_080347D4` | `ConditionBazooTheSoulEater` | Bazoo the Soul-Eater |
| condition | `F_080347F8` | `ConditionMaryokutai` | Maryokutai |
| condition | `F_080349B4` | `ConditionMiracleDig` | Miracle Dig |
| condition | `F_080349E4` | `ConditionThrowstoneUnit` | Throwstone Unit |
| condition | `F_08034A58` | `ConditionGrayWing` | Gray Wing |
| condition | `F_08034B70` | `ConditionSpellReproduction` | Spell Reproduction |
| condition | `F_08034C50` | `ConditionReversalOfGraves` | Reversal of Graves |
| condition | `F_08034C94` | `ConditionAgido` | Agido |
| condition | `F_08034CBC` | `ConditionDisappear` | Disappear |
| condition | `F_08034D00` | `ConditionBottomlessTrapHole` | Bottomless Trap Hole |
| condition | `F_08034D8C` | `ConditionFiendComedian` | Fiend Comedian |
| condition | `F_08035090` | `ConditionCardOfSanctity` | Card of Sanctity |
| condition | `F_08035164` | `ConditionHiddenSoldier` | Hidden Soldier |
| condition | `F_08035350` | `ConditionMetamorphosis` | Metamorphosis |
| condition | `F_080353D4` | `ConditionCurseOfAging` | Curse of Aging |
| condition | `F_08035418` | `ConditionNonAggressionArea` | Non Aggression Area |
| condition | `F_0803545C` | `ConditionKingsKnight` | King's Knight |
| condition | `F_080354A4` | `ConditionPaladinOfWhiteDragon` | Paladin of White Dragon |
| condition | `F_08035524` | `ConditionWaveMotionCannon` | Wave-Motion Cannon |
| condition | `F_080355D8` | `ConditionHugeRevolution` | Huge Revolution |
| condition | `F_08035688` | `ConditionThunderOfRuler` | Thunder of Ruler |
| condition | `F_08035718` | `ConditionApprenticeMagician` | Apprentice Magician |
| condition | `F_08035740` | `ConditionMagicalMarionette` | Magical Marionette |
| condition | `F_0803577C` | `ConditionRoyalMagicalLibrary` | Royal Magical Library |
| condition | `F_080357C8` | `ConditionPitchBlackPowerStone` | Pitch-Black Power Stone |
| condition | `F_08035830` | `ConditionMassDriver` | Mass Driver |
| condition | `F_08035888` | `ConditionSenriEye` | Senri Eye |
| condition | `F_0803596C` | `ConditionJarRobber` | Jar Robber |
| condition | `F_080359D4` | `ConditionMegaTonMagicalCannon` | Mega Ton Magical Cannon |
| condition | `F_08035A3C` | `ConditionHiddenBookOfSpell` | Hidden Book of Spell |
| condition | `F_08035A80` | `ConditionMiracleRestoring` | Miracle Restoring |
| condition | `F_08035AF4` | `ConditionAntiSpell` | Anti-Spell |
| condition | `F_08035BA4` | `ConditionContractWithExodia` | Contract with Exodia |
| condition | `F_08035D5C` | `ConditionTokenThanksgiving` | Token Thanksgiving |
| condition | `F_08035DA0` | `ConditionOjamaTrio` | Ojama Trio |
| condition | `F_08035DCC` | `ConditionSagesStone` | Sage's Stone |
| condition | `F_08035E14` | `ConditionLegendaryFlameLord` | Legendary Flame Lord |
| condition | `F_08035E74` | `ConditionFrozenSoul` | Frozen Soul |
| condition | `F_08035EB4` | `ConditionRayOfHope` | Ray of Hope |
| condition | `F_08035ED8` | `ConditionWitchDoctorOfChaos` | Witch Doctor of Chaos |
| condition | `F_08035EEC` | `ConditionChaosSorcerer` | Chaos Sorcerer |
| condition | `F_08035F1C` | `ConditionBlackLusterSoldierEnvoyOfTheBeginning` | Black Luster Soldier - Envoy of the Beginning |
| condition | `F_08035F80` | `ConditionOjamaDeltaHurricane` | Ojama Delta Hurricane!! |
| condition | `F_08036024` | `ConditionChaosEnd` | Chaos End |
| condition | `F_08036058` | `ConditionChaosGreed` | Chaos Greed |
| condition | `F_080360B0` | `ConditionRecycle` | Recycle |
| condition | `F_08036180` | `ConditionPrimalSeed` | Primal Seed |
| condition | `F_080361F8` | `ConditionDimensionDistortion` | Dimension Distortion |
| condition | `F_0803624C` | `ConditionReload` | Reload |
| condition | `F_080363A4` | `ConditionBlastingTheRuins` | Blasting the Ruins |
| condition | `F_080363CC` | `ConditionChainDisappearance` | Chain Disappearance |
| condition | `F_080364A8` | `ConditionStrayLambs` | Stray Lambs |
| condition | `F_0803656C` | `ConditionSalvage` | Salvage |
| condition | `F_080365C8` | `ConditionAHeroEmerges` | A Hero Emerges |
| condition | `F_08036660` | `ConditionSelfDestructButton` | Self-Destruct Button |
| condition | `F_080366A0` | `ConditionLadyNinjaYae` | Lady Ninja Yae |
| condition | `F_0803675C` | `ConditionArchlordZerato` | Archlord Zerato |
| condition | `F_08036818` | `ConditionBurstStreamOfDestruction` | Burst Stream of Destruction |
| condition | `F_08036844` | `ConditionEarthquake` | Earthquake |
| condition | `F_080368A8` | `ConditionLightOfJudgment` | Light of Judgment |
| condition | `F_08036978` | `ConditionBeckoningLight` | Beckoning Light |
| condition | `F_08036A2C` | `ConditionReturnZombie` | Return Zombie |
| condition | `F_08036AD0` | `ConditionOrderToCharge` | Order to Charge |
| condition | `F_08036B08` | `ConditionTheLawOfTheNormal` | The Law of the Normal |
| condition | `F_08036BB8` | `ConditionDesertSunlight` | Desert Sunlight |
| condition | `F_08036C1C` | `ConditionPetenTheDarkClown` | Peten the Dark Clown |
| condition | `F_08036CA4` | `ConditionTheinenTheGreatSphinx` | Theinen the Great Sphinx |
| condition | `F_08036D08` | `ConditionInfernoTempest` | Inferno Tempest |
| condition | `F_08036E34` | `ConditionRedEyesBChick` | Red-Eyes B. Chick |
| condition | `F_08036F60` | `ConditionOjamaKing` | Ojama King |
| condition | `F_08036FC0` | `ConditionMindWipe` | Mind Wipe |
| condition | `F_0803701C` | `ConditionInfernoFireBlast` | Inferno Fire Blast |
| condition | `F_08037048` | `ConditionHeavySlump` | Heavy Slump |
| condition | `F_0803707C` | `ConditionCemetaryBomb` | Cemetary Bomb |
| condition | `F_080370A8` | `ConditionTrickysMagic4` | Tricky's Magic 4 |
| condition | `F_080370F8` | `ConditionTheCreator` | The Creator |
| condition | `F_0803711C` | `ConditionTheCreatorIncarnate` | The Creator Incarnate |
| condition | `F_080371E4` | `ConditionATeamTrapDisposalUnit` | A-Team: Trap Disposal Unit |
| condition | `F_08037268` | `ConditionMokeyMokeyKing` | Mokey Mokey King |
| condition | `F_08037338` | `ConditionDivineWrath` | Divine Wrath |
| condition | `F_080374E4` | `ConditionFuhRinKaZan` | Fuh-Rin-Ka-Zan |
| condition | `F_080375BC` | `ConditionCastleGate` | Castle Gate |
| condition | `F_08037640` | `ConditionDDDynamite` | D.D. Dynamite |
| condition | `F_08037858` | `ConditionElementalBurst` | Elemental Burst |
| condition | `F_080378D0` | `ConditionOverpoweringEye` | Overpowering Eye |
| condition | `F_080378F0` | `ConditionKaibaman` | Kaibaman |
| condition | `F_080379BC` | `ConditionKingOfTheSkullServants` | King of the Skull Servants |
| condition | `F_08037A44` | `ConditionReshefTheDarkBeing` | Reshef the Dark Being |
| condition | `F_08037B28` | `ConditionKaminoteBlow` | Kaminote Blow |
| condition | `F_08037BB8` | `ConditionHeroSignal` | Hero Signal |
| condition | `F_08037C28` | `ConditionKozakysSelfDestructButton` | Kozaky's Self-Destruct Button |
| condition | `F_08037C4C` | `ConditionMispolymerization` | Mispolymerization |
| condition | `F_08037CAC` | `ConditionRockBombardment` | Rock Bombardment |
| condition | `F_08037CD0` | `ConditionTokenFeastevil` | Token Feastevil |
| condition | `F_08037D38` | `ConditionElementalHeroBubbleman` | Elemental Hero Bubbleman |
| condition | `F_08037DC8` | `ConditionWingedKuribohLV10` | Winged Kuriboh LV10 |
| condition | `F_08037E34` | `ConditionTranscendentWings` | Transcendent Wings |
| condition | `F_08037FE0` | `ConditionBubbleShuffle` | Bubble Shuffle |
| condition | `F_080380D4` | `ConditionProtectiveSoulAilin` | Protective Soul Ailin |
| condition | `F_08038144` | `ConditionDDMDifferentDimensionMaster` | D.D.M. - Different Dimension Master |
| condition | `F_08038220` | `ConditionFusionRecovery` | Fusion Recovery |
| condition | `F_080382CC` | `ConditionDesCroaking` | Des Croaking |
| condition | `F_08038358` | `ConditionPotOfGenerosity` | Pot of Generosity |
| condition | `F_08038424` | `ConditionSpiritualEarthArtKurogane` | Spiritual Earth Art - Kurogane |
| condition | `F_080384E0` | `ConditionSpiritualWaterArtAoi` | Spiritual Water Art - Aoi |
| condition | `F_08038568` | `ConditionSpiritualFireArtKurenai` | Spiritual Fire Art - Kurenai |
| condition | `F_080385C0` | `ConditionSpiritualWindArtMiyabi` | Spiritual Wind Art - Miyabi |
| condition | `F_08038618` | `ConditionARivalAppears` | A Rival Appears! |
| condition | `F_0803865C` | `ConditionConscription` | Conscription |
| cost | `F_0802D9C0` | `CostMultiply` | Multiply |
| cost | `F_0802DBAC` | `CostDarkMagicCurtain` | Dark Magic Curtain |
| cost | `F_0802DBDC` | `CostWoodlandSprite` | Woodland Sprite |
| cost | `F_0802DCA0` | `CostMultiplicationOfAnts` | Multiplication of Ants |
| cost | `F_0802DE2C` | `CostLadyAssailantOfFlames` | Lady Assailant of Flames |
| cost | `F_0802DEA0` | `CostFireSorcerer` | Fire Sorcerer |
| cost | `F_0802DEF0` | `CostCathedralOfNobles` | Cathedral of Nobles |
| cost | `F_0802E010` | `CostJowgenTheSpiritualist` | Jowgen the Spiritualist |
| cost | `F_0802E060` | `CostSpellReproduction` | Spell Reproduction |
| cost | `F_0802E1F8` | `CostCardOfSanctity` | Card of Sanctity |
| cost | `F_0802E358` | `CostMagicalMarionette` | Magical Marionette |
| cost | `F_0802E36C` | `CostRoyalMagicalLibrary` | Royal Magical Library |
| cost | `F_0802E550` | `CostLegendaryFlameLord` | Legendary Flame Lord |
| cost | `F_0802E734` | `CostLadyNinjaYae` | Lady Ninja Yae |
| cost | `F_0802EAA4` | `CostRedEyesBChick` | Red-Eyes B. Chick |
| cost | `F_0802EAC0` | `CostTrickysMagic4` | Tricky's Magic 4 |
| cost | `F_0802EB7C` | `CostReleaseRestraint` | Release Restraint |
| cost | `F_0802ED5C` | `CostElementalBurst` | Elemental Burst |
| cost | `F_0802EEB4` | `CostKingOfTheSkullServants` | King of the Skull Servants |
| cost | `F_0802F124` | `CostRockBombardment` | Rock Bombardment |
| cost | `F_0802F200` | `CostTranscendentWings` | Transcendent Wings |
| select_target | `F_08052140` | `SelectTargetStopDefense` | Stop Defense |
| select_target | `F_080521E0` | `SelectTargetBlastJuggler` | Blast Juggler |
| select_target | `F_08052490` | `SelectTargetDragonSeeker` | Dragon Seeker |
| select_target | `F_08052FE8` | `SelectTargetCopycat` | Copycat |
| select_target | `F_080535E4` | `SelectTargetBlockAttack` | Block Attack |
| select_target | `F_08053A74` | `SelectTargetBackupSoldier` | Backup Soldier |
| select_target | `F_08053D34` | `SelectTargetNoblemanOfCrossout` | Nobleman of Crossout |
| select_target | `F_08053DD8` | `SelectTargetNoblemanOfExtermination` | Nobleman of Extermination |
| select_target | `F_08053E7C` | `SelectTargetDustTornado` | Dust Tornado |
| select_target | `F_0805450C` | `SelectTargetMaskOfDispel` | Mask of Dispel |
| select_target | `F_080546C4` | `SelectTargetGroundCollapse` | Ground Collapse |
| select_target | `F_080549DC` | `SelectTargetScrollOfBewitchment` | Scroll of Bewitchment |
| select_target | `F_08054B10` | `SelectTargetMakiu` | Makiu |
| select_target | `F_08054F48` | `SelectTargetThrowstoneUnit` | Throwstone Unit |
| select_target | `F_080553EC` | `SelectTargetMaraudingCaptain` | Marauding Captain |
| select_target | `F_080555F4` | `SelectTargetBurstBreath` | Burst Breath |
| select_target | `F_08055714` | `SelectTargetEmergencyProvisions` | Emergency Provisions |
| select_target | `F_08055A64` | `SelectTargetSwarmOfLocusts` | Swarm of Locusts |
| select_target | `F_08055D38` | `SelectTargetBookOfTaiyou` | Book of Taiyou |
| select_target | `F_08055DC8` | `SelectTargetMetamorphosis` | Metamorphosis |
| select_target | `F_08056368` | `SelectTargetPoisonOfTheOldMan` | Poison of the Old Man |
| select_target | `F_080563E4` | `SelectTargetMassDriver` | Mass Driver |
| select_target | `F_08056638` | `SelectTargetChaosSorcerer` | Chaos Sorcerer |
| select_target | `F_0805670C` | `SelectTargetBlackLusterSoldierEnvoyOfTheBeginning` | Black Luster Soldier - Envoy of the Beginning |
| select_target | `F_080567E0` | `SelectTargetPrimalSeed` | Primal Seed |
| select_target | `F_080568F4` | `SelectTargetDarkMagicianOfChaos` | Dark Magician of Chaos |
| select_target | `F_08056A0C` | `SelectTargetSalvage` | Salvage |
| select_target | `F_08056B1C` | `SelectTargetDestructionRing` | Destruction Ring |
| select_target | `F_08056CE4` | `SelectTargetMystikWok` | Mystik Wok |
| select_target | `F_08056ED4` | `SelectTargetNinjitsuArtOfTransformation` | Ninjitsu Art of Transformation |
| select_target | `F_08056FBC` | `SelectTargetCorpseOfYataGarasu` | Corpse of Yata-Garasu |
| select_target | `F_080570D4` | `SelectTargetDesertapir` | Desertapir |
| select_target | `F_080571F0` | `SelectTargetSpiritCaller` | Spirit Caller |
| select_target | `F_080573B8` | `SelectTargetOrderToCharge` | Order to Charge |
| select_target | `F_08057480` | `SelectTargetSoulReversal` | Soul Reversal |
| select_target | `F_08057560` | `SelectTargetPetenTheDarkClown` | Peten the Dark Clown |
| select_target | `F_08057A0C` | `SelectTargetOjamaKing` | Ojama King |
| select_target | `F_08057C98` | `SelectTargetDarkFactoryOfMassProduction` | Dark Factory of Mass Production |
| select_target | `F_08057E10` | `SelectTargetInfernoFireBlast` | Inferno Fire Blast |
| select_target | `F_08057EE8` | `SelectTargetNinjitsuArtOfDecoy` | Ninjitsu Art of Decoy |
| select_target | `F_08057FBC` | `SelectTargetHarpiesHuntingGround` | Harpies' Hunting Ground |
| select_target | `F_08057FDC` | `SelectTargetGranmargTheRockMonarch` | Granmarg the Rock Monarch |
| select_target | `F_080580E0` | `SelectTargetBlastMagician` | Blast Magician |
| select_target | `F_08058338` | `SelectTargetOverpoweringEye` | Overpowering Eye |
| select_target | `F_08058640` | `SelectTargetSparkGun` | Spark Gun |
| select_target | `F_08058710` | `SelectTargetBESCrystalCore` | B.E.S. Crystal Core |
| select_target | `F_080587C8` | `SelectTargetProtectiveSoulAilin` | Protective Soul Ailin |
| select_target | `F_080588C0` | `SelectTargetSpiritualEarthArtKurogane` | Spiritual Earth Art - Kurogane |
| select_target | `F_080589F8` | `SelectTargetARivalAppears` | A Rival Appears! |
| select_target | `StateMachineEffectResolution` | `SelectTargetMobiusTheFrostMonarch` | Mobius the Frost Monarch |
| select_target | `StateMachineEffectSelectionUi` | `SelectTargetDonZaloog` | Don Zaloog |

## Used only by cut cards (unchanged) (116)

| slot | current | proposed | cards |
|---|---|---|---|
| handler | `F_08038D68` | `— ?` | #4089 |
| handler | `F_08039300` | `— ?` | #4205 |
| handler | `F_08039874` | `— ?` | #4268 |
| handler | `F_0803AEE8` | `— ?` | #4435 |
| handler | `F_0803AF9C` | `— ?` | #4468 |
| handler | `F_0803B224` | `— ?` | #4503 |
| handler | `F_0803B4A0` | `— ?` | #4592 |
| handler | `F_0803B6E4` | `— ?` | #4617 |
| handler | `F_0803B7C4` | `— ?` | #4647 |
| handler | `F_0803B7D0` | `— ?` | #4657 |
| handler | `F_0803B8A0` | `— ?` | #4667 |
| handler | `F_0803BB7C` | `— ?` | #4691 |
| handler | `F_0803BE10` | `— ?` | #4695 |
| handler | `F_0803BE1C` | `— ?` | #4736; #4746 |
| handler | `F_0803C990` | `— ?` | #4769 |
| handler | `F_0803C9BC` | `— ?` | #4775 |
| handler | `F_0803D180` | `— ?` | #4814 |
| handler | `F_0803D4E4` | `— ?` | #4826 |
| handler | `F_0803DC88` | `— ?` | #4839 |
| handler | `F_0803E3AC` | `— ?` | #4848 |
| handler | `F_0803ED14` | `— ?` | #4879 |
| handler | `F_0803F0D4` | `— ?` | #4889 |
| handler | `F_0803F1BC` | `— ?` | #4894 |
| handler | `F_0803F75C` | `— ?` | #4902 |
| handler | `F_08041760` | `— ?` | #4985 |
| handler | `F_08041AF4` | `— ?` | #4991 |
| handler | `F_08041B5C` | `— ?` | #5001 |
| handler | `F_08041E84` | `— ?` | #5009 |
| handler | `F_08041F04` | `— ?` | #5011 |
| handler | `F_08042174` | `— ?` | #5040 |
| handler | `F_08042228` | `— ?` | #5044 |
| handler | `F_080422E8` | `— ?` | #5097 |
| handler | `F_080423D4` | `— ?` | #5098 |
| handler | `F_08042400` | `— ?` | #5099 |
| handler | `F_08042404` | `— ?` | #5101 |
| handler | `F_08042884` | `— ?` | #5118 |
| handler | `F_08042CF4` | `— ?` | #5133 |
| handler | `F_08042EF4` | `— ?` | #5152 |
| handler | `F_08042FBC` | `— ?` | #5153 |
| handler | `F_08043904` | `— ?` | #5202 |
| handler | `F_08043A08` | `— ?` | #5218 |
| handler | `F_08043A98` | `— ?` | #5222 |
| handler | `F_080442B4` | `— ?` | #5246 |
| handler | `F_08044C6C` | `— ?` | #5261 |
| handler | `F_08044C78` | `— ?` | #5264 |
| handler | `F_08044DB8` | `— ?` | #5267 |
| handler | `F_08045178` | `— ?` | #5306 |
| handler | `F_08045B2C` | `— ?` | #5404 |
| handler | `F_080460AC` | `— ?` | #5429 |
| handler | `F_0804622C` | `— ?` | #5435 |
| handler | `F_080469A4` | `— ?` | #5518 |
| handler | `F_08046B80` | `— ?` | #5530 |
| handler | `F_08046BC4` | `— ?` | #5535 |
| handler | `F_08046E6C` | `— ?` | #5541 |
| handler | `F_080470DC` | `— ?` | #5546 |
| handler | `F_080471A0` | `— ?` | #5550 |
| handler | `F_080495C4` | `— ?` | #5851 |
| handler | `F_0804C480` | `— ?` | #6101 |
| handler | `F_0804C544` | `— ?` | #6102 |
| handler | `F_0804CA84` | `— ?` | #6135 |
| handler | `F_0804E0C4` | `— ?` | #6284 |
| handler | `ReturnZero` | `— ?` | #4589 |
| can_target | `F_0802A460` | `— ?` | #4691 |
| can_target | `F_0802AC1C` | `— ?` | #5118 |
| can_target | `F_0802AD40` | `— ?` | #5152 |
| can_target | `F_0802AF28` | `— ?` | #5315 |
| can_target | `F_0802B140` | `— ?` | #5331 |
| condition | `F_08031940` | `— ?` | #4078 |
| condition | `F_08031DA8` | `— ?` | #4592 |
| condition | `F_08031DD0` | `— ?` | #4657 |
| condition | `F_08031E2C` | `— ?` | #4667 |
| condition | `F_080325A0` | `— ?` | #4839 |
| condition | `F_08033180` | `— ?` | #4894 |
| condition | `F_080332D4` | `— ?` | #4902 |
| condition | `F_08033AF0` | `— ?` | #4985 |
| condition | `F_08033BA0` | `— ?` | #4991 |
| condition | `F_08033D7C` | `— ?` | #5009 |
| condition | `F_08033DA8` | `— ?` | #5011 |
| condition | `F_08033EAC` | `— ?` | #5099 |
| condition | `F_08033FB0` | `— ?` | #5101 |
| condition | `F_080340D0` | `— ?` | #5109 |
| condition | `F_0803412C` | `— ?` | #5133 |
| condition | `F_08034230` | `— ?` | #5153 |
| condition | `F_080344B0` | `— ?` | #5202 |
| condition | `F_0803451C` | `— ?` | #5218 |
| condition | `F_080348CC` | `— ?` | #5261 |
| condition | `F_08034960` | `— ?` | #5264 |
| condition | `F_080349B0` | `— ?` | #5267 |
| condition | `F_08034D88` | `— ?` | #5404 |
| condition | `F_08034F04` | `— ?` | #5435 |
| condition | `F_080351E8` | `— ?` | #5518 |
| condition | `F_08035244` | `— ?` | #5530 |
| condition | `F_080353F8` | `— ?` | #5545 |
| condition | `F_080362B4` | `— ?` | #5851 |
| condition | `F_08036D80` | `— ?` | #6101 |
| condition | `F_08037678` | `— ?` | #6284 |
| cost | `F_0802D88C` | `— ?` | #4667 |
| cost | `F_0802DDB4` | `— ?` | #5153 |
| cost | `F_0802E2A4` | `— ?` | #5541 |
| cost | `F_0802EA74` | `— ?` | #6101 |
| cost | `F_0802EC38` | `— ?` | #6284 |
| select_target | `F_0802DE14` | `— ?` | #5109 |
| select_target | `F_080528B0` | `— ?` | #4592 |
| select_target | `F_08052E7C` | `— ?` | #4657 |
| select_target | `F_08052F2C` | `— ?` | #4691 |
| select_target | `F_08053274` | `— ?` | #4839 |
| select_target | `F_08053F34` | `— ?` | #4991 |
| select_target | `F_0805425C` | `— ?` | #5009 |
| select_target | `F_0805436C` | `— ?` | #5040 |
| select_target | `F_0805446C` | `— ?` | #5099 |
| select_target | `F_08054640` | `— ?` | #5118 |
| select_target | `F_08054C00` | `— ?` | #5264 |
| select_target | `F_08054DB8` | `— ?` | #5246 |
| select_target | `F_08054EBC` | `— ?` | #5315 |
| select_target | `F_0805555C` | `— ?` | #5331 |
| select_target | `F_080577BC` | `— ?` | #6101 |
