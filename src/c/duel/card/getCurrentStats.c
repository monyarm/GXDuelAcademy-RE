#include "global.h"
#include "card_ids.h"
#include "card_types.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardStats.h"
#include "structs/CurrentStats.h"
#include "structs/DuelField.h"
#include "structs/Duelist.h"
#include "structs/TargetSelect.h"
#include "structs/TokenRecord.h"

extern struct TokenRecord token_records_lookup[]; /* const would let the compiler keep a record's fields */
/* by field spell and type of the monster */
extern const s16 field_bonuses[][24];

s32 CountCardInEffect(u32 player, enum CardId card, s32 exclude);
s32 CountCardInZones(enum CardId, s32, u16, enum ZoneMask, enum CardStateMask, s32);
s32 CountCopiesInOnePosition(s32 player, s32 card);
s32 CountMonsters(s32 player);
s32 CountMonstersOfType(u32 player, u32 type);
s32 CountOtherMonstersOfType(u32 player, u32 type, u32 except);
u16 CardHasAttribute(u32 location, enum Attribute attribute);
u32 GetFieldSpell(void);
s32 GetOriginalAtk(u32 location);
void GetOriginalStats(s32 location, s32 *atk, s32 *def);
u16 IsNameOnField(s32 location);
u16 MonsterHasAttribute(struct CurrentStats *monster, s32 attribute);

#define LINK_VALUE(entry) (HIGH_BYTE(entry) >> 4)
/* the card the stats are asked of, and who controls it */
#define THE_CARD                 LOCATION_CARD(location)
#define ITS_PLAYER               Duelist[controller]
#define NUMBER(location)         card_number_to_id[LOCATION_CARD(location).card]
#define TYPE_OF(location)        CARD_STATS_RACE(card_stats[LOCATION_CARD(location).card])
#define FIELD_CARD(player, zone) DUEL_FIELD->select.field[player][zone]
#define ATK_AND_DEF              (CURRENT_ATK | CURRENT_DEF)
#define FACE_UP_COPIES(card, players)                                 \
    CountCardInZones(card, LOCATION_NONE, players, ZONE_MASK_MONSTER, \
                     STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE, 0)

#define TRAP_MONSTER(type, element, stars)          \
    if (zone == ZONE_MONSTER && THE_CARD.face_up) { \
        stats->race = type;                         \
        stats->attribute = element;                 \
        stats->level = stars;                       \
    }                                               \
    break

/* cases of the lists below */
#define GAIN(changed, atk_gain, def_gain) \
    if (which & (changed)) {              \
        stats->atk += atk_gain;           \
        stats->def += def_gain;           \
    }                                     \
    break
#define GAIN_IF(changed, condition, atk_gain, def_gain) \
    if (which & (changed) && (condition)) {             \
        stats->atk += atk_gain;                         \
        stats->def += def_gain;                         \
    }                                                   \
    break
#define GAIN_ATK(amount)                           \
    if (which & CURRENT_ATK) stats->atk += amount; \
    break
#define GAIN_ATK_IF(condition, amount)                            \
    if (which & CURRENT_ATK && (condition)) stats->atk += amount; \
    break
#define GAIN_DEF(amount)                           \
    if (which & CURRENT_DEF) stats->def += amount; \
    break
#define FIELD_GAIN_FOR(element)                \
    if (MonsterHasAttribute(stats, element)) { \
        stats->atk += 500;                     \
        stats->def -= 400;                     \
    }                                          \
    break

static inline enum Type TypeOf(s32 location) {
    return CARD_STATS_RACE(card_stats[LOCATION_CARD(location).card]);
}

/* one number for each of `number` things; as a plain product the operands change places */
static inline s32 Times(s32 number, s32 each) {
    return number * each;
}

/* works out what `which` asks for of the card at `location` with everything that changes it now: its own text, the cards
   linked to it, the other cards on the field, the field spell */
void GetCurrentStats(u8 location, struct CurrentStats *stats, CurrentStat16 which) {
    s32 i, j, count;
    s32 equips = 0;
    u32 controller = LOCATION_PLAYER(THE_CARD.zone);
    u32 zone = LOCATION_SLOT(THE_CARD.zone);
    s32 atk, def;

    stats->card = THE_CARD.card;
    if (IS_TOKEN_SLOT(LOCATION_SLOT(location))) {
        s32 token = THE_CARD.card - 1;

        stats->race = (u8)TOKEN_RACE(token_records_lookup[token]);
        stats->attribute = TOKEN_ATTRIBUTE(token_records_lookup[token]);
        stats->level = token_records_lookup[token].level;
        stats->atk = token_records_lookup[token].atk;
        stats->def = token_records_lookup[token].def;
    } else {
        stats->race = CARD_STATS_RACE(card_stats[stats->card]);
        switch (stats->race) {
            case TYPE_SPELL:
                stats->attribute = 0;
                return;
            case TYPE_TRAP:
                stats->attribute = 1;
                switch (card_number_to_id[stats->card]) {
                    case CARD_EMBODIMENT_OF_APOPHIS:
                        TRAP_MONSTER(TYPE_REPTILE, ATTR_EARTH, 4);
                    case CARD_METAL_REFLECT_SLIME:
                        TRAP_MONSTER(TYPE_AQUA, ATTR_WATER, 10);
                    case CARD_ORD_5935:
                        TRAP_MONSTER(TYPE_ZOMBIE, ATTR_DARK, 4);
                    case CARD_RED_GADGET_STRONGHOLD:
                        TRAP_MONSTER(TYPE_MACHINE, ATTR_EARTH, 4);
                    default:
                        return;
                }
                break;
            default:
                stats->race = CARD_STATS_RACE(card_stats[stats->card]);
                stats->attribute = CARD_STATS_ATTRIBUTE(card_stats[stats->card]);
                stats->level = CARD_STATS_LEVEL(card_stats[stats->card]);
                break;
        }
        GetOriginalStats(location, &atk, &def);
        stats->atk = atk;
        stats->def = def;
    }
    switch (zone) {
        case ZONE_MONSTER:
            break;
        case ZONE_HAND:
            if (GetFieldSpell() == CARD_A_LEGENDARY_OCEAN && MonsterHasAttribute(stats, ATTR_WATER) &&
                stats->level > 1u)
                stats->level--;
            return;
        default:
            return;
    }
    if (!THE_CARD.face_up) return;
    if (!IS_TOKEN_SLOT(LOCATION_SLOT(location))) {
        switch (card_number_to_id[stats->card]) {
            case CARD_RELINQUISHED:
            case CARD_THOUSAND_EYES_RESTRICT:
                stats->atk = 0;
                stats->def = 0;
                for (i = 0; i < THE_CARD.linked_by_count; i++) {
                    u16 linked = LOW_BYTE(THE_CARD.linked_by[i]);
                    u32 kind = LINK_KIND(THE_CARD.linked_by[i]);
                    u32 card = LOCATION_CARD(linked).card;

                    if (kind == CARD_LINK_ABSORBED && LOCATION_CARD(linked).face_up) {
                        s32 atk, def;

                        GetOriginalStats(linked, &atk, &def);
                        stats->atk = atk;
                        stats->def = def;
                    }
                }
                break;
            case CARD_COPYCAT:
                if (which & ATK_AND_DEF && LOW_BYTE(THE_CARD.effect_value) != LOCATION_NONE) {
                    s32 atk, def;

                    GetOriginalStats(LOW_BYTE(THE_CARD.effect_value), &atk, &def);
                    stats->atk = atk;
                    stats->def = def;
                }
                break;
            case CARD_ARSENAL_BUG:
                if (which & ATK_AND_DEF) {
                    s32 found = 0;

                    for (i = 0; i < 5 && !found; i++) {
                        u32 other = FIELD_CARD(controller, i);

                        if (other != LOCATION_NONE && other != location && LOCATION_CARD(other).face_up &&
                            LOCATION_CARD(other).race == TYPE_INSECT)
                            found = 1;
                    }
                    if (!found) {
                        stats->atk = 1000;
                        stats->def = 1000;
                    }
                }
                break;
            case CARD_CHAOS_NECROMANCER:
                stats->atk = 0;
                for (i = 0; i < ITS_PLAYER.graveyard_count; i++)
                    if (LOCATION_CARD(ITS_PLAYER.graveyard[i]).race <= TYPE_REPTILE) stats->atk += 300;
                break;
            case CARD_GREN_MAJU_DA_EIZA:
                stats->atk = ITS_PLAYER.removed_count * 400;
                stats->def = ITS_PLAYER.removed_count * 400;
                break;
            case CARD_MOKEY_MOKEY:
                if (ITS_PLAYER.mokey_mokey_smackdown_active) stats->atk = 3000;
                break;
            case CARD_HOMUNCULUS_THE_ALCHEMIC_BEING:
                if (which & CURRENT_ATTRIBUTE) {
                    if (THE_CARD.effect_value >= ATTR_LIGHT && THE_CARD.effect_value <= ATTR_WIND)
                        stats->attribute = THE_CARD.effect_value;
                }
                break;
            case CARD_RED_GADGET_STRONGHOLD:
                if (THE_CARD.face_up) {
                    u32 found = 0;

                    for (i = 0; i < 5; i++) {
                        u32 other = FIELD_CARD(controller, i);

                        if (other != LOCATION_NONE && !IS_TOKEN_SLOT_U32(LOCATION_SLOT(other)) &&
                            LOCATION_CARD(other).face_up) {
                            switch (card_number_to_id[LOCATION_CARD(other).card]) {
                                case CARD_GREEN_GADGET:
                                    found |= 1;
                                    break;
                                case CARD_RED_GADGET:
                                    found |= 2;
                                    break;
                                case CARD_YELLOW_GADGET:
                                    found |= 4;
                                    break;
                            }
                        }
                    }
                    if (found == 7) stats->atk = 3000;
                }
                break;
        }
    }
    if (which & (CURRENT_RACE | CURRENT_ATTRIBUTE)) {
        for (i = 0; i < 2; i++) {
            for (j = 5; j < 10; j++) {
                u32 other = FIELD_CARD(i, j);

                if (other != LOCATION_NONE && LOCATION_CARD(other).face_up &&
                    !TestCardFlagAt(other, CARD_FLAG_NEGATED)) {
                    u16 effect_value = LOCATION_CARD(other).effect_value;

                    switch (card_number_to_id[LOCATION_CARD(other).card]) {
                        case CARD_DNA_SURGERY:
                            if (which & CURRENT_RACE) stats->race = effect_value;
                            break;
                        case CARD_DNA_TRANSPLANT:
                            if (which & CURRENT_ATTRIBUTE) stats->attribute = effect_value;
                            break;
                    }
                }
            }
        }
    }
    for (i = 0; i < THE_CARD.linked_by_count; i++) {
        u16 linked = LOW_BYTE(THE_CARD.linked_by[i]);
        u32 kind = LINK_KIND(THE_CARD.linked_by[i]);
        u32 value = LINK_VALUE(THE_CARD.linked_by[i]);
        u32 card = LOCATION_CARD(linked).card;
        u32 effect_value = LOCATION_CARD(linked).effect_value;
        u32 turn_counter = LOCATION_CARD(linked).turn_counter;
        u32 player = LOCATION_PLAYER(LOCATION_CARD(linked).zone);

        switch (kind) {
            case CARD_LINK_EQUIP:
            case CARD_LINK_UNION:
                if (!TestCardFlagAt(linked, CARD_FLAG_NEGATED)) {
                    switch (card_number_to_id[card]) {
                        case CARD_LEGENDARY_SWORD:
                            GAIN_IF(ATK_AND_DEF, stats->race == TYPE_WARRIOR, 300, 300);
                        case CARD_SWORD_OF_DARK_DESTRUCTION:
                            GAIN_IF(ATK_AND_DEF, MonsterHasAttribute(stats, ATTR_DARK), 400, -200);
                        case CARD_DARK_ENERGY:
                            GAIN_IF(ATK_AND_DEF, stats->race == TYPE_FIEND, 300, 300);
                        case CARD_AXE_OF_DESPAIR:
                            GAIN_ATK(1000);
                        case CARD_LASER_CANNON_ARMOR:
                            GAIN_IF(ATK_AND_DEF, stats->race == TYPE_INSECT, 300, 300);
                        case CARD_INSECT_ARMOR_WITH_LASER_CANNON:
                            GAIN_ATK_IF(stats->race == TYPE_INSECT, 700);
                        case CARD_ELFS_LIGHT:
                            GAIN_IF(ATK_AND_DEF, MonsterHasAttribute(stats, ATTR_LIGHT), 400, -200);
                        case CARD_BEAST_FANGS:
                            GAIN_IF(ATK_AND_DEF, stats->race == TYPE_BEAST, 300, 300);
                        case CARD_STEEL_SHELL:
                            GAIN_IF(ATK_AND_DEF, MonsterHasAttribute(stats, ATTR_WATER), 400, -200);
                        case CARD_VILE_GERMS:
                            GAIN_IF(ATK_AND_DEF, stats->race == TYPE_PLANT, 300, 300);
                        case CARD_BLACK_PENDANT:
                            GAIN_ATK(500);
                        case CARD_SILVER_BOW_AND_ARROW:
                            GAIN_IF(ATK_AND_DEF, stats->race == TYPE_FAIRY, 300, 300);
                        case CARD_HORN_OF_LIGHT:
                            GAIN_DEF(800);
                        case CARD_HORN_OF_THE_UNICORN:
                            GAIN(ATK_AND_DEF, 700, 700);
                        case CARD_DRAGON_TREASURE:
                            GAIN_IF(ATK_AND_DEF, stats->race == TYPE_DRAGON, 300, 300);
                        case CARD_ELECTRO_WHIP:
                            GAIN_IF(ATK_AND_DEF, stats->race == TYPE_THUNDER, 300, 300);
                        case CARD_CYBER_SHIELD:
                            if (which & CURRENT_ATK) {
                                switch (card_number_to_id[stats->card]) {
                                    case CARD_HARPIE_LADY:
                                    case CARD_HARPIE_LADY_SISTERS:
                                    case CARD_CYBER_HARPIE_LADY:
                                    case CARD_HARPIE_LADY_1:
                                    case CARD_HARPIE_LADY_2:
                                    case CARD_HARPIE_LADY_3:
                                        stats->atk += 500;
                                        break;
                                }
                            }
                            break;
                        case CARD_MYSTICAL_MOON:
                            GAIN_IF(ATK_AND_DEF, stats->race == TYPE_BEAST_WARRIOR, 300, 300);
                        case CARD_MALEVOLENT_NUZZLER:
                            GAIN_ATK(700);
                        case CARD_VIOLET_CRYSTAL:
                            GAIN_IF(ATK_AND_DEF, stats->race == TYPE_ZOMBIE, 300, 300);
                        case CARD_BOOK_OF_SECRET_ARTS:
                            GAIN_IF(ATK_AND_DEF, stats->race == TYPE_SPELLCASTER, 300, 300);
                        case CARD_INVIGORATION:
                            GAIN_IF(ATK_AND_DEF, MonsterHasAttribute(stats, ATTR_EARTH), 400, -200);
                        case CARD_MACHINE_CONVERSION_FACTORY:
                            GAIN_IF(ATK_AND_DEF, stats->race == TYPE_MACHINE, 300, 300);
                        case CARD_RAISE_BODY_HEAT:
                            GAIN_IF(ATK_AND_DEF, stats->race == TYPE_DINOSAUR, 300, 300);
                        case CARD_FOLLOW_WIND:
                            GAIN_IF(ATK_AND_DEF, stats->race == TYPE_WINGED_BEAST, 300, 300);
                        case CARD_POWER_OF_KAISHIN:
                            GAIN_IF(ATK_AND_DEF, stats->race == TYPE_AQUA, 300, 300);
                        case CARD_ORD_4657:
                            GAIN_ATK(500);
                        case CARD_SALAMANDRA:
                            GAIN_ATK_IF(MonsterHasAttribute(stats, ATTR_FIRE), 700);
                        case CARD_METALMORPH:
                            GAIN(ATK_AND_DEF, 300, 300);
                        case CARD_BRIGHT_CASTLE:
                            GAIN_ATK_IF(MonsterHasAttribute(stats, ATTR_LIGHT), 700);
                        case CARD_ORD_4806:
                            if (which & ATK_AND_DEF && stats->race == TYPE_MACHINE) {
                                switch (effect_value) {
                                    case 1:
                                        stats->atk += 700;
                                        break;
                                    case 2:
                                        stats->def += 700;
                                        break;
                                }
                            }
                            break;
                        case CARD_BURNING_SPEAR:
                            GAIN_IF(ATK_AND_DEF, MonsterHasAttribute(stats, ATTR_FIRE), 400, -200);
                        case CARD_GUST_FAN:
                            GAIN_IF(ATK_AND_DEF, MonsterHasAttribute(stats, ATTR_WIND), 400, -200);
                        case CARD_SWORD_OF_DEEP_SEATED:
                            GAIN(ATK_AND_DEF, 500, 500);
                        case CARD_ORD_4877:
                            if (which & CURRENT_ATK && stats->race != TYPE_MACHINE)
                                stats->atk -= turn_counter * 300;
                            break;
                        case CARD_ORD_4888:
                            GAIN(ATK_AND_DEF, -500, -500);
                        case CARD_ORD_4890:
                            if (which & CURRENT_ATK) stats->atk += 700 - turn_counter * 200;
                            break;
                        case CARD_ORD_5010:
                            GAIN_ATK_IF(stats->race == TYPE_WARRIOR, 700);
                        case CARD_ORD_5091:
                            GAIN_ATK(-500);
                        case CARD_MASK_OF_BRUTALITY:
                            GAIN(ATK_AND_DEF, 1000, -1000);
                        case CARD_LIGHTNING_BLADE:
                            GAIN_ATK_IF(stats->race == TYPE_WARRIOR, 800);
                        case CARD_SCROLL_OF_BEWITCHMENT:
                            if (which & CURRENT_ATTRIBUTE) stats->attribute = effect_value;
                            break;
                        case CARD_UNITED_WE_STAND:
                            if (which & ATK_AND_DEF) {
                                s32 count = 0;

                                for (j = 0; j < 5; j++) {
                                    if (FIELD_CARD(player, j) != LOCATION_NONE &&
                                        LOCATION_CARD(FIELD_CARD(player, j)).face_up)
                                        count++;
                                }
                                stats->atk += count * 800;
                                stats->def += count * 800;
                            }
                            break;
                        case CARD_MAGE_POWER:
                            if (which & ATK_AND_DEF) {
                                s32 count = 0;

                                for (j = 5; j < 11; j++)
                                    if (FIELD_CARD(player, j) != LOCATION_NONE) count++;
                                stats->atk += count * 500;
                                stats->def += count * 500;
                            }
                            break;
                        case CARD_DARK_MAGICIANS_TOME_OF_BLACK_MAGIC:
                            if (which & CURRENT_ATK) {
                                switch (card_number_to_id[stats->card]) {
                                    case CARD_DARK_MAGICIAN:
                                    case CARD_DARK_MAGICIAN_GIRL:
                                    case CARD_ORD_5165:
                                        stats->atk += 700;
                                        break;
                                }
                            }
                            break;
                        case CARD_CYCLON_LASER:
                            GAIN_ATK_IF(card_number_to_id[stats->card] == CARD_GRADIUS, 300);
                        case CARD_ORD_5279:
                            if (which & ATK_AND_DEF && stats->race == TYPE_WARRIOR) {
                                stats->atk += 500;
                                stats->def += 500;
                            }
                            if (which & CURRENT_RACE) stats->race = TYPE_DRAGON;
                            break;
                        case CARD_CESTUS_OF_DAGLA:
                            GAIN_ATK_IF(stats->race == TYPE_FAIRY, 500);
                        case CARD_ORD_5388:
                            GAIN_ATK_IF(stats->race == TYPE_WARRIOR, 800);
                        case CARD_DEMOTION:
                            if (which & CURRENT_LEVEL) {
                                if (stats->level > 3u) stats->level -= 2;
                                else stats->level = 1;
                            }
                            break;
                        case CARD_BIG_BANG_SHOT:
                            GAIN_ATK(400);
                        case CARD_ORD_5724:
                            GAIN_ATK(300);
                        case CARD_ORD_5725:
                            GAIN_ATK(-1000);
                        case CARD_ORD_5726:
                            GAIN_ATK(500);
                        case CARD_ORD_5727:
                            GAIN_ATK(500);
                        case CARD_ORD_5728:
                            if (which & CURRENT_ATK) stats->def += 500;
                            break;
                        case CARD_ORD_5729:
                            GAIN_ATK(-500);
                        case CARD_FUHMA_SHURIKEN:
                            if (which & CURRENT_ATK) {
                                switch (card_number_to_id[stats->card]) {
                                    case CARD_ARMED_NINJA:
                                    case CARD_CRIMSON_NINJA:
                                    case CARD_ORD_5817:
                                    case CARD_NINJA_GRANDMASTER_SASUKE:
                                    case CARD_WHITE_NINJA:
                                    case CARD_LADY_NINJA_YAE:
                                        stats->atk += 700;
                                        break;
                                }
                            }
                            break;
                        case CARD_FUSION_WEAPON:
                            GAIN_IF(CURRENT_ATK, IsFusionMonster(stats->card) && stats->level <= 6u, 1500,
                                    1500);
                        case CARD_RITUAL_WEAPON:
                            GAIN_IF(CURRENT_ATK, IsRitualMonster(stats->card) && stats->level <= 6u, 1500,
                                    1500);
                        case CARD_Y_DRAGON_HEAD:
                            GAIN(CURRENT_ATK, 400, 400);
                        case CARD_Z_METAL_TANK:
                            GAIN(CURRENT_ATK, 600, 600);
                        case CARD_PITCH_DARK_DRAGON:
                            GAIN(CURRENT_ATK, 400, 400);
                        case CARD_ORD_5583:
                            GAIN(CURRENT_ATK, 900, 900);
                        case CARD_ZOMBIE_TIGER:
                            GAIN(CURRENT_ATK, 500, 500);
                        case CARD_ORD_5591:
                        case CARD_KOITSU:
                            GAIN_ATK(3000);
                        case CARD_DOITSU:
                            GAIN_ATK(2500);
                    }
                }
                equips++;
                break;
            case CARD_LINK_THIS_TURN:
                switch (card_number_to_id[card]) {
                    case CARD_ORD_4268:
                        GAIN_ATK(700);
                    case CARD_REINFORCEMENTS:
                        GAIN_ATK(500);
                    case CARD_CASTLE_WALLS:
                        GAIN_DEF(500);
                    case CARD_RUSH_RECKLESSLY:
                        GAIN_ATK(700);
                    case CARD_THE_RELIABLE_GUARDIAN:
                        GAIN_DEF(700);
                    case CARD_SNAKE_FANG:
                        GAIN_DEF(-500);
                    case CARD_GRACEFUL_DICE:
                        GAIN(ATK_AND_DEF, value * 100, value * 100);
                    case CARD_SKULL_DICE:
                        if (which & ATK_AND_DEF) {
                            stats->atk -= value * 100;
                            stats->def -= value * 100;
                        }
                        break;
                    case CARD_ORD_5067:
                        if (which & CURRENT_ATK) stats->atk -= (effect_value + 1) * 500;
                        break;
                    case CARD_LIMITER_REMOVAL:
                        if (which & CURRENT_ATK) stats->atk *= 2;
                        break;
                    case CARD_MASK_OF_WEAKNESS:
                        GAIN_ATK(-700);
                    case CARD_DEAL_OF_PHANTOM:
                        if (which & CURRENT_ATK) {
                            for (j = 0; j < Duelist[player].graveyard_count; j++)
                                if (TYPE_OF(Duelist[player].graveyard[j]) <= TYPE_REPTILE) stats->atk += 100;
                        }
                        break;
                    case CARD_CURSE_OF_AGING:
                        GAIN(ATK_AND_DEF, -500, -500);
                    case CARD_ORD_5838:
                        GAIN_ATK(CARD_STATS_DEF(card_stats[stats->card]) * 10);
                    case CARD_ORD_5859: {
                        if (which & CURRENT_DEF) {
                            s32 gain = Duelist[OPPONENT(player)].hand_count * 200;

                            stats->atk += gain;
                            stats->def += gain;
                        }
                        break;
                    }
                    case CARD_THE_BIG_MARCH_OF_ANIMALS:
                        GAIN_ATK(CountOtherMonstersOfType(controller, TYPE_BEAST, LOCATION_NONE) * 200);
                    case CARD_RISING_ENERGY:
                        GAIN_ATK(1500);
                }
                break;
            case CARD_LINK_WHILE_ON_FIELD:
                if (card) {
                    switch (card_number_to_id[card]) {
                        case CARD_ORD_4089:
                            GAIN(ATK_AND_DEF, (effect_value + 1) * 200, (effect_value + 1) * 200);
                        case CARD_SHADOW_SPELL:
                            GAIN_ATK(-700);
                    }
                }
                break;
            case CARD_LINK_UNK_7:
                GAIN_ATK(200);
            case CARD_LINK_ATK_GAIN:
                GAIN_ATK(linked);
            case CARD_LINK_FOR_GOOD:
                if (which & ATK_AND_DEF) {
                    stats->atk -= (effect_value + 1) * 500;
                    stats->def -= (effect_value + 1) * 500;
                }
                break;
            case CARD_LINK_UNTIL_NEXT_TURN_ENDS:
                GAIN_ATK(300);
            case CARD_LINK_SERKET_GAIN:
                GAIN_ATK(500);
            case CARD_LINK_ZOMBYRA_LOSS:
                if (which & CURRENT_ATK) stats->atk -= 200;
                break;
            case CARD_LINK_UNK_14:
                GAIN(ATK_AND_DEF, 300, 300);
            case CARD_LINK_POWER_BOND:
                if (which & CURRENT_ATK) stats->atk += GetOriginalAtk(location);
                break;
        }
    }
    if (!IS_TOKEN_SLOT(LOCATION_SLOT(location))) {
        switch (card_number_to_id[stats->card]) {
            case CARD_SWAMP_BATTLEGUARD:
                if (which & CURRENT_ATK) {
                    count = FACE_UP_COPIES(CARD_LAVA_BATTLEGUARD, PLAYER_MASK(controller));
                    stats->atk += count * 500;
                }
                break;
            case CARD_LAVA_BATTLEGUARD:
                if (which & CURRENT_ATK) {
                    count = FACE_UP_COPIES(CARD_SWAMP_BATTLEGUARD, PLAYER_MASK(controller));
                    stats->atk += count * 500;
                }
                break;
            case CARD_SHADOW_GHOUL:
                if (which & CURRENT_ATK)
                    for (j = 0; j < ITS_PLAYER.graveyard_count; j++)
                        if (TYPE_OF(ITS_PLAYER.graveyard[j]) <= TYPE_REPTILE) stats->atk += 100;
                break;
            case CARD_WODAN_THE_RESIDENT_OF_THE_FOREST:
                if (which & CURRENT_ATK) {
                    stats->atk += CountMonstersOfType(0, TYPE_PLANT) * 100;
                    stats->atk += CountMonstersOfType(1, TYPE_PLANT) * 100;
                }
                break;
            case CARD_HARPIES_PET_DRAGON:
                if (which & ATK_AND_DEF) {
                    s32 plain = FACE_UP_COPIES(CARD_HARPIE_LADY, PLAYER_MASK_BOTH);
                    s32 cyber = FACE_UP_COPIES(CARD_CYBER_HARPIE_LADY, PLAYER_MASK_BOTH);
                    s32 first = FACE_UP_COPIES(CARD_HARPIE_LADY_1, PLAYER_MASK_BOTH);
                    s32 second = FACE_UP_COPIES(CARD_HARPIE_LADY_2, PLAYER_MASK_BOTH);
                    s32 third = FACE_UP_COPIES(CARD_HARPIE_LADY_3, PLAYER_MASK_BOTH);

                    count = plain + cyber + first + second + third;

                    stats->atk += count * 300;
                    stats->def += count * 300;
                }
                break;
            case CARD_MASTER_OF_DRAGON_SOLDIER:
                GAIN_ATK(CountOtherMonstersOfType(controller, TYPE_DRAGON, location) * 500);
            case CARD_SLATE_WARRIOR:
                GAIN_IF(ATK_AND_DEF, TestCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT), 500, 500);
            case CARD_SATELLITE_CANNON:
                if (which & ATK_AND_DEF) stats->atk += THE_CARD.turn_counter * 1000;
                break;
            case CARD_MACHINE_KING:
                if (which & CURRENT_ATK) {
                    stats->atk += CountMonstersOfType(0, TYPE_MACHINE) * 100;
                    stats->atk += CountMonstersOfType(1, TYPE_MACHINE) * 100;
                }
                break;
            case CARD_MAHA_VAILO:
                GAIN_ATK(equips * 500);
            case CARD_MUKA_MUKA:
                GAIN(ATK_AND_DEF, ITS_PLAYER.hand_count * 300, ITS_PLAYER.hand_count * 300);
            case CARD_DARK_MAGICIAN_GIRL:
            case CARD_TOON_DARK_MAGICIAN_GIRL:
                if (which & CURRENT_ATK) {
                    for (i = 0; i < 2; i++) {
                        for (j = 0; j < Duelist[i].graveyard_count; j++) {
                            switch (NUMBER(Duelist[i].graveyard[j])) {
                                case CARD_DARK_MAGICIAN:
                                case CARD_MAGICIAN_OF_BLACK_CHAOS:
                                case CARD_ORD_5165:
                                    stats->atk += 300;
                                    break;
                            }
                        }
                    }
                }
                break;
            case CARD_INSECT_QUEEN:
                if (which & CURRENT_ATK) {
                    stats->atk += CountMonstersOfType(0, TYPE_INSECT) * 200;
                    stats->atk += CountMonstersOfType(1, TYPE_INSECT) * 200;
                }
                break;
            case CARD_DARK_PALADIN:
                if (which & CURRENT_ATK) {
                    for (i = 0; i < 2; i++) {
                        for (j = 0; j < Duelist[i].graveyard_count; j++) {
                            u32 other = Duelist[i].graveyard[j];

                            if (other != LOCATION_NONE && TypeOf(other) == TYPE_DRAGON) stats->atk += 500;
                        }
                        for (j = 0; j < 5; j++) {
                            u32 other = FIELD_CARD(i, j);

                            if (other != LOCATION_NONE && LOCATION_CARD(other).race == TYPE_DRAGON &&
                                LOCATION_CARD(other).face_up)
                                stats->atk += 500;
                        }
                    }
                }
                break;
            case CARD_BUSTER_BLADER:
                if (which & CURRENT_ATK) {
                    for (i = 0; i < Duelist[OPPONENT(controller)].graveyard_count; i++) {
                        u32 other = Duelist[OPPONENT(controller)].graveyard[i];

                        if (other != LOCATION_NONE && TypeOf(other) == TYPE_DRAGON) stats->atk += 500;
                    }
                    for (i = 0; i < 5; i++) {
                        u32 other = FIELD_CARD(OPPONENT(controller), i);

                        if (other != LOCATION_NONE && LOCATION_CARD(other).race == TYPE_DRAGON &&
                            LOCATION_CARD(other).face_up)
                            stats->atk += 500;
                    }
                }
                break;
            case CARD_FLASH_ASSAILANT:
                if (which & ATK_AND_DEF) {
                    stats->atk -= ITS_PLAYER.hand_count * 400;
                    stats->def -= ITS_PLAYER.hand_count * 400;
                }
                break;
            case CARD_ORD_4925:
                if (which & CURRENT_ATK) {
                    s32 found = 0;

                    for (i = 0; i < 5 && !found; i++)
                        if (FIELD_CARD(OPPONENT(controller), i) != LOCATION_NONE) found = 1;
                    if (found) stats->atk -= 1000;
                }
                break;
            case CARD_INSECT_SOLDIERS_OF_THE_SKY:
                GAIN_ATK_IF(TestCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT), 1000);
            case CARD_LUMINOUS_SOLDIER:
                GAIN_ATK_IF(TestCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT), 500);
            case CARD_INJECTION_FAIRY_LILY:
                GAIN_ATK_IF(TestCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT), 3000);
            case CARD_ORD_5096:
                if (which & CURRENT_ATK) stats->atk -= CountMonsters(OPPONENT(controller)) * 200;
                break;
            case CARD_SPIRIT_OF_FLAMES:
                GAIN_ATK_IF(controller == DUEL_FIELD->select.turn_player &&
                                DUEL_FIELD->select.phase == PHASE_BATTLE,
                            300);
            case CARD_THE_ROCK_SPIRIT:
                GAIN_ATK_IF(controller != DUEL_FIELD->select.turn_player &&
                                DUEL_FIELD->select.phase == PHASE_BATTLE,
                            300);
            case CARD_MUDORA:
                if (which & CURRENT_ATK)
                    for (i = 0; i < ITS_PLAYER.graveyard_count; i++)
                        if (TYPE_OF(ITS_PLAYER.graveyard[i]) == TYPE_FAIRY) stats->atk += 200;
                break;
            case CARD_GRADIUS_OPTION:
                if (which & ATK_AND_DEF) {
                    u16 target = THE_CARD.link_target;

                    if (target != LOCATION_NONE && !IS_TOKEN_SLOT(LOCATION_SLOT(target)) &&
                        LOCATION_SLOT(LOCATION_CARD(target).zone) == ZONE_MONSTER &&
                        LOCATION_CARD(target).face_up) {
                        struct CurrentStats gradius;

                        GetCurrentStats(target, &gradius, ATK_AND_DEF);
                        stats->atk = gradius.atk;
                        stats->def = gradius.def;
                        if (stats->atk < 0) stats->atk = 0;
                        if (stats->def < 0) stats->def = 0;
                        return;
                    }
                }
                break;
            case CARD_LEGENDARY_FIEND:
                GAIN_ATK(THE_CARD.turn_counter * 700);
            case CARD_AMAZONESS_PALADIN:
                if (which & CURRENT_ATK) {
                    for (i = 0; i < 5; i++) {
                        u32 other = FIELD_CARD(controller, i);

                        if (other != LOCATION_NONE && LOCATION_CARD(other).face_up) {
                            switch (card_number_to_id[LOCATION_CARD(other).card]) {
                                case CARD_AMAZON_ARCHER:
                                case CARD_AMAZONESS_SWORDS_WOMAN:
                                case CARD_ORD_5291:
                                case CARD_AMAZONESS_FIGHTER:
                                case CARD_AMAZONESS_PALADIN:
                                case CARD_ORD_5646:
                                case CARD_ORD_5647:
                                    stats->atk += 100;
                                    break;
                            }
                        }
                    }
                }
                break;
            case CARD_MAGICAL_MARIONETTE:
                GAIN_ATK(THE_CARD.spell_counters * 200);
            case CARD_BREAKER_THE_MAGICAL_WARRIOR:
                GAIN_ATK(THE_CARD.spell_counters * 300);
            case CARD_EXODIA_NECROSS:
                GAIN_ATK(THE_CARD.turn_counter * 500);
            case CARD_GYAKU_GIRE_PANDA:
                GAIN_ATK(CountMonsters(OPPONENT(controller)) * 500);
            case CARD_EMES_THE_INFINITY:
                if (which & ATK_AND_DEF) stats->atk += THE_CARD.turn_counter * 700;
                break;
            case CARD_THEBAN_NIGHTMARE:
                if (which & CURRENT_ATK && !ITS_PLAYER.hand_count) {
                    s32 empty = 1;

                    for (i = 5; i < 10 && empty; i++)
                        if (FIELD_CARD(controller, i) != LOCATION_NONE) empty = 0;
                    if (empty) stats->atk += 1500;
                }
                break;
            case CARD_THEINEN_THE_GREAT_SPHINX:
                GAIN_ATK_IF(TestCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT_2), 3000);
            case CARD_ULTIMATE_BASEBALL_KID:
                if (which & CURRENT_ATK) {
                    for (i = 0; i < 2; i++)
                        for (j = 0; j < 5; j++) {
                            u32 other = FIELD_CARD(i, j);
                            if (other != LOCATION_NONE && other != location && LOCATION_CARD(other).face_up &&
                                CardHasAttribute(other, ATTR_FIRE))
                                stats->atk += 1000;
                        }
                }
                break;
            case CARD_ELEMENT_DRAGON:
                if (which & ATK_AND_DEF) {
                    s32 count = 0;

                    for (i = 0; i < 2 && !count; i++)
                        for (j = 0; j < 10 && !count; j++) {
                            u32 other = FIELD_CARD(i, j);
                            if (other != LOCATION_NONE && other != location && LOCATION_CARD(other).face_up &&
                                CardHasAttribute(other, ATTR_FIRE))
                                count++;
                        }
                    if (stats->attribute == ATTR_FIRE) count++;
                    if (count > 0) stats->atk += 500;
                }
                break;
            case CARD_ENRAGED_MUKA_MUKA:
                GAIN(ATK_AND_DEF, ITS_PLAYER.hand_count * 400, ITS_PLAYER.hand_count * 400);
            case CARD_PENUMBRAL_SOLDIER_LADY:
                GAIN_ATK_IF(TestCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT), 1000);
            case CARD_RAGING_FLAME_SPRITE:
                GAIN_ATK(THE_CARD.turn_counter * 1000);
            case CARD_MAJI_GIRE_PANDA:
            case CARD_MILLENNIUM_SCORPION:
                GAIN_ATK(THE_CARD.turn_counter * 500);
            case CARD_RED_EYES_DARKNESS_DRAGON:
                if (which & CURRENT_ATK)
                    for (i = 0; i < ITS_PLAYER.graveyard_count; i++)
                        if (LOCATION_CARD(ITS_PLAYER.graveyard[i]).race == TYPE_DRAGON) stats->atk += 300;
                break;
            case CARD_BATTERYMAN_AA:
                if (which & ATK_AND_DEF) {
                    s32 count = CountCopiesInOnePosition(controller, card_number_to_id[stats->card]);
                    if (count < 0) stats->def -= count * 1000;
                    if (count > 0) stats->atk += count * 1000;
                }
                break;
            case CARD_STEAMROID:
                if (which & CURRENT_ATK) {
                    if (TestCardFlagAt(location, CARD_FLAG_ATTACKS_MONSTER)) stats->atk += 500;
                    if (TestCardFlagAt(location, CARD_FLAG_IS_ATTACKED)) stats->atk -= 500;
                }
                break;
            case CARD_CYBERNETIC_CYCLOPEAN:
                GAIN_ATK_IF(!ITS_PLAYER.hand_count, 1000);
            case CARD_ELEMENTAL_HERO_SHINING_FLARE_WINGMAN:
                if (which & CURRENT_ATK) {
                    s32 count = 0;

                    for (i = 0; i < ITS_PLAYER.graveyard_count; i++) {
                        switch (NUMBER(ITS_PLAYER.graveyard[i])) {
                            case CARD_ELEMENTAL_HERO_AVIAN:
                            case CARD_ELEMENTAL_HERO_BURSTINATRIX:
                            case CARD_ELEMENTAL_HERO_CLAYMAN:
                            case CARD_ELEMENTAL_HERO_SPARKMAN:
                            case CARD_ELEMENTAL_HERO_FLAME_WINGMAN:
                            case CARD_ELEMENTAL_HERO_THUNDER_GIANT:
                            case CARD_ELEMENTAL_HERO_BUBBLEMAN:
                            case CARD_ELEMENTAL_HERO_SHINING_FLARE_WINGMAN:
                                count++;
                                break;
                        }
                    }
                    stats->atk += count * 300;
                }
                break;
        }
    }
    switch (stats->race) {
        case TYPE_MACHINE:
            if (which & ATK_AND_DEF) {
                s32 count = CountCopiesInOnePosition(controller, CARD_BATTERYMAN_C);
                if (count < 0) stats->def -= count * 500;
                if (count > 0) stats->atk += count * 500;
            }
            break;
        case TYPE_PLANT:
            if (which & ATK_AND_DEF) {
                s32 count =
                    CountCardInZones(CARD_FAIRY_KING_TRUESDALE, LOCATION_NONE, PLAYER_MASK(controller),
                                     ZONE_MASK_MONSTER, STATE_FACE_UP | STATE_DEFENSE, 0);
                stats->atk += count * 500;
                stats->def += count * 500;
            }
            break;
        case TYPE_WARRIOR:
            if (which & CURRENT_ATK) {
                s32 count = CountCardInEffect(0, CARD_ORD_5327, LOCATION_NONE) +
                            CountCardInEffect(1, CARD_ORD_5327, LOCATION_NONE);
                if (count > 0) {
                    stats->atk += Times(CountMonstersOfType(0, TYPE_WARRIOR), count * 200);
                    stats->atk += Times(CountMonstersOfType(1, TYPE_WARRIOR), count * 200);
                    stats->atk += Times(CountMonstersOfType(0, TYPE_SPELLCASTER), count * 200);
                    stats->atk += Times(CountMonstersOfType(1, TYPE_SPELLCASTER), count * 200);
                }
            }
            break;
    }
    if (which & CURRENT_ATK) {
        if (MonsterHasAttribute(stats, ATTR_LIGHT)) {
            stats->atk += FACE_UP_COPIES(CARD_HOSHININGEN, PLAYER_MASK_BOTH) * 500;
            stats->atk -= FACE_UP_COPIES(CARD_WITCHS_APPRENTICE, PLAYER_MASK_BOTH) * 400;
        }
        if (MonsterHasAttribute(stats, ATTR_DARK)) {
            stats->atk -= FACE_UP_COPIES(CARD_HOSHININGEN, PLAYER_MASK_BOTH) * 400;
            stats->atk += FACE_UP_COPIES(CARD_WITCHS_APPRENTICE, PLAYER_MASK_BOTH) * 500;
        }
        if (MonsterHasAttribute(stats, ATTR_WATER)) {
            stats->atk += FACE_UP_COPIES(CARD_STAR_BOY, PLAYER_MASK_BOTH) * 500;
            stats->atk -= FACE_UP_COPIES(CARD_LITTLE_CHIMERA, PLAYER_MASK_BOTH) * 400;
            stats->atk -=
                CountCardInZones(CARD_LIGHTNING_BLADE, LOCATION_NONE, PLAYER_MASK_BOTH, ZONE_MASK_SPELL_TRAP,
                                 STATE_FACE_UP | STATE_ATTACK | STATE_IN_EFFECT, 0) *
                500;
        }
        if (MonsterHasAttribute(stats, ATTR_FIRE)) {
            stats->atk -= FACE_UP_COPIES(CARD_STAR_BOY, PLAYER_MASK_BOTH) * 400;
            stats->atk += FACE_UP_COPIES(CARD_LITTLE_CHIMERA, PLAYER_MASK_BOTH) * 500;
        }
        if (MonsterHasAttribute(stats, ATTR_EARTH)) {
            stats->atk += FACE_UP_COPIES(CARD_MILUS_RADIANT, PLAYER_MASK_BOTH) * 500;
            stats->atk -= FACE_UP_COPIES(CARD_BLADEFLY, PLAYER_MASK_BOTH) * 400;
        }
        if (MonsterHasAttribute(stats, ATTR_WIND)) {
            stats->atk -= FACE_UP_COPIES(CARD_MILUS_RADIANT, PLAYER_MASK_BOTH) * 400;
            stats->atk += FACE_UP_COPIES(CARD_BLADEFLY, PLAYER_MASK_BOTH) * 500;
            stats->atk += FACE_UP_COPIES(CARD_HARPIE_LADY_1, PLAYER_MASK_BOTH) * 300;
        }
    }
    {
        u16 field = GetFieldSpell();

        switch (field) {
            case CARD_FOREST:
            case CARD_WASTELAND:
            case CARD_MOUNTAIN:
            case CARD_SOGEN:
            case CARD_UMI:
            case CARD_YAMI:
                stats->atk += field_bonuses[field - CARD_FOREST][stats->race];
                stats->def += field_bonuses[field - CARD_FOREST][stats->race];
                break;
            case CARD_CHORUS_OF_SANCTUARY:
                if (THE_CARD.defense_position) stats->def += 500;
                break;
            case CARD_GAIA_POWER:
                FIELD_GAIN_FOR(ATTR_EARTH);
            case CARD_UMIIRUKA:
                FIELD_GAIN_FOR(ATTR_WATER);
            case CARD_MOLTEN_DESTRUCTION:
                FIELD_GAIN_FOR(ATTR_FIRE);
            case CARD_RISING_AIR_CURRENT:
                FIELD_GAIN_FOR(ATTR_WIND);
            case CARD_LUMINOUS_SPARK:
                FIELD_GAIN_FOR(ATTR_LIGHT);
            case CARD_MYSTIC_PLASMA_ZONE:
                FIELD_GAIN_FOR(ATTR_DARK);
            case CARD_A_LEGENDARY_OCEAN:
                if (MonsterHasAttribute(stats, ATTR_WATER)) {
                    stats->atk += 200;
                    stats->def += 200;
                    if (stats->level > 1u) stats->level--;
                }
                break;
            case CARD_HARPIES_HUNTING_GROUND:
                if (stats->race == TYPE_WINGED_BEAST) {
                    stats->atk += 200;
                    stats->def += 200;
                }
                break;
        }
    }
    if (which & CURRENT_ATK && controller == DUEL_FIELD->select.turn_player &&
        DUEL_FIELD->select.phase == PHASE_BATTLE) {
        if (FACE_UP_COPIES(CARD_SOUL_OF_PURITY_AND_LIGHT, PLAYER_MASK(OPPONENT(controller))))
            stats->atk -= 300;
        stats->atk += CountCardInEffect(controller, CARD_BANNER_OF_COURAGE, LOCATION_NONE) * 200;
    }
    if (which & ATK_AND_DEF && IsNameOnField(location)) {
        s32 count = CountCardInZones(CARD_AQUA_CHORUS, LOCATION_NONE, PLAYER_MASK_BOTH, ZONE_MASK_SPELL_TRAP,
                                     STATE_FACE_UP | STATE_ATTACK | STATE_IN_EFFECT, 0);
        if (count) {
            stats->atk += count * 500;
            stats->def += count * 500;
        }
    }
    if (which & CURRENT_DEF)
        stats->def += CountCardInEffect(controller, CARD_YELLOW_LUSTER_SHIELD, LOCATION_NONE) * 300;
    if (NUMBER(location) == CARD_8_CLAWS_SCORPION && which & CURRENT_ATK &&
        TestCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT))
        stats->atk = 2400;
    if (stats->atk < 0) stats->atk = 0;
    if (stats->def < 0) stats->def = 0;
}
