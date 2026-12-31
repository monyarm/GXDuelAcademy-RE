#include "global.h"
#include "structs/CardStats.h"
#include "card_ids.h"
#include "card_types.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/BattleState.h"
#include "structs/Duelist.h"

s32 CountCardInEffect(u32 player, enum CardId card, s32 exclude);
s32 CountCardInZones(enum CardId, s32, u16, enum ZoneMask, enum CardStateMask, s32);
s32 CountLinkedCardsNamed(u32 location, enum CardId card, u32 check_negated, u32 link_kinds);
s32 CountMonsters(s32 player);
enum CardId GetFieldInEffect(void);
u32 GetFieldSpell(void);
s32 GetOriginalAtk(u32 location);
s32 HalfRoundedUp(s32 value);
u16 HasPiercingDamage(s32 location);
u16 CardHasAttribute(u32 location, enum Attribute attribute);
void ApplySanctuaryInTheSky(struct BattleState *battle);

#define NUMBER(location)          card_number_to_id[LOCATION_CARD(location).card]
#define CARD_OF(owner, location)  Duelist[owner].cards[LOCATION_SLOT(location)]
#define ATTACKER                  battle->attacker
#define TARGET                    battle->target
#define SIDE(player)              battle->sides[player]
#define OTHER                     battle->sides[OPPONENT(player)]
#define HAS_EQUIP(location, card) CountLinkedCardsNamed(location, card, 1, MASK_BIT(CARD_LINK_EQUIP))

/* works out the attack: both sides' ATK, DEF and what of them the battle compares, who takes how much damage, and which
   monsters are destroyed */
void CalculateBattle(struct BattleState *battle, s32 player, u16 zero_atk) {
    s32 i;

    for (i = 0; i < 2; i++) {
        struct BattleSide *side = &SIDE(i);
        u32 location;
        u32 owner;

        location = i == player ? ATTACKER : TARGET;
        owner = LOCATION_U8_PLAYER(location);
        if (i == player || !battle->direct_attack) {
            side->location = location;
            side->atk = CARD_OF(owner, location).atk;
            side->def = CARD_OF(owner, location).def;
            side->attribute = CARD_OF(owner, location).attribute;
            side->race = CARD_OF(owner, location).race;
            side->defense_position = CARD_OF(owner, location).defense_position;
        } else {
            side->location = LOCATION_NONE;
            side->atk = 0;
            side->def = 0;
            side->attribute = 0;
            side->race = 0;
            side->defense_position = 1;
        }
        side->destroyed = 0;
        side->damage = 0;
    }
    if (battle->direct_attack) {
        OTHER.atk = 0;
        OTHER.def = 0;
    }
    if (battle->attacker_atk_zeroed) SIDE(player).atk = 0;
    SIDE(player).battle_value = SIDE(player).atk;
    OTHER.battle_value = OTHER.atk;
    SIDE(player).defense_position = 0;
    if (battle->direct_attack) {
        TARGET = LOCATION_NONE;
        OTHER.damage = SIDE(player).atk;
        OTHER.battle_value = 0;
        if (OTHER.damage && CountCardInEffect(OPPONENT(player), CARD_ORD_5111, LOCATION_NONE) > 0 &&
            (GetFieldInEffect() == CARD_UMI || GetFieldInEffect() == CARD_A_LEGENDARY_OCEAN))
            OTHER.damage = 0;
        switch (NUMBER(ATTACKER)) {
            case CARD_SUSA_SOLDIER:
                OTHER.damage /= 2;
                break;
            case CARD_PIRANHA_ARMY:
                OTHER.damage *= 2;
                break;
        }
        if (HAS_EQUIP(ATTACKER, CARD_ROD_OF_THE_MINDS_EYE)) OTHER.damage = 1000;
        ApplySanctuaryInTheSky(battle);
        if (Duelist[OPPONENT(player)].waboku_active && NUMBER(ATTACKER) != CARD_GRAVEKEEPERS_VASSAL) {
            OTHER.destroyed = 0;
            OTHER.damage = 0;
        }
        if (Duelist[OPPONENT(player)].winged_kuriboh_active) OTHER.damage = 0;
        return;
    }
    switch (NUMBER(ATTACKER)) {
        case CARD_KINETIC_SOLDIER:
            if (OTHER.race == TYPE_WARRIOR) {
                SIDE(player).atk += 2000;
                SIDE(player).def += 2000;
            }
            break;
        case CARD_THE_HUNTER_WITH_7_WEAPONS:
            if (LOCATION_CARD(ATTACKER).effect_value == OTHER.race) SIDE(player).atk += 1000;
            break;
        case CARD_MIRAGE_KNIGHT:
            SIDE(player).atk += GetOriginalAtk(TARGET);
            break;
        case CARD_ELEMENTAL_HERO_AVIAN:
        case CARD_ELEMENTAL_HERO_BURSTINATRIX:
        case CARD_ELEMENTAL_HERO_CLAYMAN:
        case CARD_ELEMENTAL_HERO_SPARKMAN:
        case CARD_ELEMENTAL_HERO_FLAME_WINGMAN:
        case CARD_ELEMENTAL_HERO_THUNDER_GIANT:
        case CARD_ELEMENTAL_HERO_BUBBLEMAN:
        case CARD_ELEMENTAL_HERO_SHINING_FLARE_WINGMAN:
            if (GetFieldSpell() == CARD_SKYSCRAPER && LOCATION_CARD(ATTACKER).atk < LOCATION_CARD(TARGET).atk)
                SIDE(player).atk += 1000;
            break;
    }
    if (HAS_EQUIP(ATTACKER, CARD_ORD_5534)) {
        if (OTHER.defense_position) {
            if (OTHER.def >= 2500) SIDE(player).atk += 2500;
        } else {
            if (OTHER.atk >= 2500) SIDE(player).atk += 2500;
        }
    }
    switch (NUMBER(TARGET)) {
        case CARD_DARK_ARTIST:
            if (CardHasAttribute(ATTACKER, ATTR_LIGHT)) OTHER.def /= 2;
            break;
        case CARD_KINETIC_SOLDIER:
            if (SIDE(player).race == TYPE_WARRIOR) {
                OTHER.atk += 2000;
                OTHER.def += 2000;
            }
            break;
        case CARD_THE_HUNTER_WITH_7_WEAPONS:
            if (LOCATION_CARD(TARGET).effect_value == SIDE(player).race) OTHER.atk += 1000;
            break;
        case CARD_MIRAGE_KNIGHT:
            OTHER.atk += CARD_STATS_ATK(card_stats[LOCATION_CARD(ATTACKER).card]) * 10;
            break;
    }
    if (zero_atk) SIDE(player).atk = 0;
    SIDE(player).battle_value = SIDE(player).atk;
    OTHER.battle_value = OTHER.atk;
    if (OTHER.defense_position) OTHER.battle_value = OTHER.def;
    {
        s32 count = HAS_EQUIP(ATTACKER, CARD_METALMORPH);

        SIDE(player).battle_value += HalfRoundedUp(OTHER.atk) * count;
    }
    /* again, but too late for battle_value */
    if (HAS_EQUIP(ATTACKER, CARD_ORD_5534)) {
        if (OTHER.defense_position) {
            if (OTHER.def >= 2500) SIDE(player).atk += 2500;
        } else {
            if (OTHER.atk >= 2500) SIDE(player).atk += 2500;
        }
    }
    if (HAS_EQUIP(TARGET, CARD_ORD_5534)) {
        if (SIDE(player).defense_position) {
            if (SIDE(player).def >= 2500) OTHER.atk += 2500;
        } else {
            if (SIDE(player).atk >= 2500) OTHER.atk += 2500;
        }
    }
    if (SIDE(player).battle_value == OTHER.battle_value) {
        if (!OTHER.defense_position && SIDE(player).battle_value) {
            SIDE(player).destroyed = !SIDE(player).defense_position;
            OTHER.destroyed = 1;
            if (NUMBER(ATTACKER) == CARD_KAISER_GLIDER) SIDE(player).destroyed = 0;
            if (NUMBER(TARGET) == CARD_KAISER_GLIDER) OTHER.destroyed = 0;
            if (CountCardInEffect(player, CARD_KISHIDO_SPIRIT, LOCATION_NONE) > 0) SIDE(player).destroyed = 0;
            if (CountCardInEffect(OPPONENT(player), CARD_KISHIDO_SPIRIT, LOCATION_NONE) > 0)
                OTHER.destroyed = 0;
        }
    } else if (SIDE(player).battle_value > OTHER.battle_value) {
        u32 damages_player = 0;
        u16 pierces[2];

        if (!OTHER.defense_position) damages_player = 1;
        if (HasPiercingDamage(ATTACKER)) damages_player = 1;
        pierces[0] = 0;
        pierces[1] = 0;
        for (i = 0; i < LOCATION_CARD(ATTACKER).linked_by_count; i++) {
            u16 entry = LOCATION_CARD(ATTACKER).linked_by[i];
            s32 location = LOW_BYTE(entry);
            enum CardLink kind = LINK_KIND(entry);

            switch (NUMBER(location)) {
                case CARD_FAIRY_METEOR_CRUSH:
                case CARD_CYCLON_LASER:
                case CARD_BIG_BANG_SHOT:
                    if (!TestCardFlagAt(location, CARD_FLAG_NEGATED) && kind == CARD_LINK_EQUIP)
                        pierces[OPPONENT(LOCATION_PLAYER(LOCATION_CARD(location).zone))] = 1;
                    break;
                case CARD_PITCH_DARK_DRAGON:
                case CARD_KOITSU:
                    if (!TestCardFlagAt(location, CARD_FLAG_NEGATED) && kind == CARD_LINK_UNION)
                        pierces[OPPONENT(LOCATION_PLAYER(LOCATION_CARD(location).zone))] = 1;
                    break;
            }
        }
        if (pierces[OPPONENT(player)]) damages_player = 1;
        if (pierces[player]) SIDE(player).damage = SIDE(player).battle_value - OTHER.battle_value;
        if (damages_player) OTHER.damage = SIDE(player).battle_value - OTHER.battle_value;
        OTHER.destroyed = 1;
    } else {
        SIDE(player).damage = OTHER.battle_value - SIDE(player).battle_value;
        if (!OTHER.defense_position) SIDE(player).destroyed = 1;
        switch (NUMBER(TARGET)) {
            case CARD_GIANT_AXE_MUMMY:
                if (battle->target_defense_position && !battle->target_face_up) SIDE(player).destroyed = 1;
                break;
            case CARD_THOUSAND_NEEDLES:
                if (battle->target_defense_position) SIDE(player).destroyed = 1;
                break;
            case CARD_DES_KANGAROO:
                if (battle->target_defense_position) SIDE(player).destroyed = 1;
                break;
        }
        if (Duelist[OPPONENT(player)].destruction_punch_active) SIDE(player).destroyed = 1;
    }
    switch (NUMBER(ATTACKER)) {
        case CARD_MECHANICAL_SPIDER:
            if (CardHasAttribute(TARGET, ATTR_DARK)) OTHER.destroyed = 1;
            break;
        case CARD_SATELLITE_CANNON:
            if (LOCATION_CARD(TARGET).level <= 7) SIDE(player).destroyed = 0;
            break;
        case CARD_ORD_5067:
            SIDE(player).destroyed = 0;
            SIDE(player).damage = 0;
            break;
        case CARD_OBNOXIOUS_CELTIC_GUARD:
            if (OTHER.atk >= 1900) SIDE(player).destroyed = 0;
            break;
        case CARD_SUSA_SOLDIER:
            OTHER.damage /= 2;
            break;
        case CARD_F_G_D:
            if (CardHasAttribute(TARGET, ATTR_EARTH) || CardHasAttribute(TARGET, ATTR_WATER) ||
                CardHasAttribute(TARGET, ATTR_FIRE) || CardHasAttribute(TARGET, ATTR_WIND) ||
                CardHasAttribute(TARGET, ATTR_DARK))
                SIDE(player).destroyed = 0;
            break;
        case CARD_DARK_FLARE_KNIGHT:
            SIDE(player).damage = 0;
            break;
        case CARD_BIG_CORE:
        case CARD_EXODIA_NECROSS:
        case CARD_MARSHMALLON:
        case CARD_CASTLE_GATE:
        case CARD_B_E_S_CRYSTAL_CORE:
            SIDE(player).destroyed = 0;
            break;
        case CARD_GYROID:
            if (TestCardFlagAt(ATTACKER, CARD_FLAG_ONCE_PER_TURN_EFFECT)) {
                SIDE(player).destroyed = 0;
                if (battle == &BattleState)
                    QueueActionParams(PLAYER_ACTION(player, ACTION_CLEAR_CARD_FLAG), ATTACKER,
                                      CARD_FLAG_ONCE_PER_TURN_EFFECT);
            }
            break;
    }
    OTHER.destroy_after_battle = 0;
    SIDE(player).destroy_after_battle = 0;
    if (HAS_EQUIP(ATTACKER, CARD_ORD_5010) && LOCATION_CARD(TARGET).race == TYPE_DRAGON)
        OTHER.destroy_after_battle = 1;
    if (HAS_EQUIP(TARGET, CARD_ORD_5010) && LOCATION_CARD(ATTACKER).race == TYPE_DRAGON)
        SIDE(player).destroy_after_battle = 1;
    switch (NUMBER(TARGET)) {
        case CARD_STONE_STATUE_OF_THE_AZTECS:
            if (SIDE(player).damage) SIDE(player).damage *= 2;
            break;
        case CARD_REFLECT_BOUNDER:
            if (!LOCATION_CARD(TARGET).defense_position) OTHER.destroyed = 0;
            break;
        case CARD_SATELLITE_CANNON:
            if (LOCATION_CARD(ATTACKER).level <= 7) OTHER.destroyed = 0;
            break;
        case CARD_OBNOXIOUS_CELTIC_GUARD:
            if (SIDE(player).atk >= 1900) OTHER.destroyed = 0;
            break;
        case CARD_SUSA_SOLDIER:
            SIDE(player).damage /= 2;
            break;
        case CARD_F_G_D:
            if (CardHasAttribute(ATTACKER, ATTR_EARTH) || CardHasAttribute(ATTACKER, ATTR_WATER) ||
                CardHasAttribute(ATTACKER, ATTR_FIRE) || CardHasAttribute(ATTACKER, ATTR_WIND) ||
                CardHasAttribute(ATTACKER, ATTR_DARK))
                OTHER.destroyed = 0;
            break;
        case CARD_DARK_FLARE_KNIGHT:
            OTHER.damage = 0;
            break;
        case CARD_BIG_CORE:
        case CARD_EXODIA_NECROSS:
        case CARD_MARSHMALLON:
        case CARD_CASTLE_GATE:
        case CARD_B_E_S_CRYSTAL_CORE:
            OTHER.destroyed = 0;
            break;
        case CARD_GYROID:
            if (TestCardFlagAt(TARGET, CARD_FLAG_ONCE_PER_TURN_EFFECT) && OTHER.destroyed) {
                OTHER.destroyed = 0;
                if (battle == &BattleState)
                    QueueActionParams(PLAYER_ACTION(OPPONENT(player), ACTION_CLEAR_CARD_FLAG), TARGET,
                                      CARD_FLAG_ONCE_PER_TURN_EFFECT);
            }
            break;
    }
    if (OTHER.damage && HAS_EQUIP(ATTACKER, CARD_ROD_OF_THE_MINDS_EYE)) OTHER.damage = 1000;
    if (SIDE(player).damage && HAS_EQUIP(TARGET, CARD_ROD_OF_THE_MINDS_EYE)) SIDE(player).damage = 1000;
    if (Duelist[OPPONENT(player)].waboku_active && NUMBER(ATTACKER) != CARD_GRAVEKEEPERS_VASSAL) {
        OTHER.destroyed = 0;
        OTHER.damage = 0;
    }
    ApplySanctuaryInTheSky(battle);
    if (CountLinkedCardsNamed(TARGET, CARD_NINJITSU_ART_OF_DECOY, 1, MASK_BIT(CARD_LINK_WHILE_ON_FIELD)))
        OTHER.destroyed = 0;
    if (CountLinkedCardsNamed(ATTACKER, CARD_NINJITSU_ART_OF_DECOY, 1, MASK_BIT(CARD_LINK_WHILE_ON_FIELD)))
        SIDE(player).destroyed = 0;
    if (Duelist[OPPONENT(player)].winged_kuriboh_active) OTHER.damage = 0;
    if (OTHER.damage && CountCardInEffect(OPPONENT(player), CARD_ORD_5111, LOCATION_NONE) > 0)
        switch (GetFieldInEffect()) {
            case CARD_UMI:
            case CARD_A_LEGENDARY_OCEAN:
                OTHER.damage = 0;
        }
    if (SIDE(player).damage && CountCardInEffect(player, CARD_ORD_5111, LOCATION_NONE) > 0)
        switch (GetFieldInEffect()) {
            case CARD_UMI:
            case CARD_A_LEGENDARY_OCEAN:
                SIDE(player).damage = 0;
        }
    for (i = 0; i < 2; i++)
        if (CountCardInZones(CARD_SPIRIT_BARRIER, LOCATION_NONE, PLAYER_MASK(i), ZONE_MASK_SPELL_TRAP,
                             STATE_ACTIVE, 1) &&
            CountMonsters(i) > 0)
            SIDE(i).damage = 0;
}
