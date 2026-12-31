#include "global.h"
#include "card_ids.h"
#include "card_predicates/elemental_hero_cases.inc"
#include "card_predicates/gravekeepers_monster_cases.inc"
#include "card_predicates/harpie_lady_cases.inc"
#include "card_predicates/is_spirit_monster_cases.inc"
#include "card_predicates/named_dark_magician_cases.inc"
#include "card_predicates/named_harpie_lady_cases.inc"
#include "card_predicates/named_polymerization_cases.inc"
#include "card_predicates/skull_servant_cases.inc"
#include "card_predicates/toon_cases.inc"
#include "card_types.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/field_commands.h"
#include "structs/CardListParams.h"
#include "structs/CardStats.h"
#include "structs/DuelField.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

void AddLocationToCardList(u8 location);
void AddToListOnce(u8 location);
s32 CanBeSpecialSummonedByEffect(s32 player, s32 location);
s32 CannotBeSpecialSummoned(u16 card);
u16 CanSpecialSummonFromGraveyard(s32 player, u16 location);
u16 CardHasAttribute(u32 location, Attribute32 attribute);
u16 CountFaceUpCards(s32 player, u16 card, s32 exclude);
s32 GetCardListCount(void);
s32 GetCardListLocation(s32 entry);
s32 GetToonClass(u16 card);
u16 HasZoneForSpellTrap(u32 player, u16 card);
s32 HasDragonCannonMaterials(s32 player, u16 card);
s32 IsEffectMonster(u16 card);
s32 IsFlipEffectMonster(u16 card);
s32 IsRitualMonster(u16 card);
s32 IsSpiritMonster(u16 card);
s32 ListFusionMaterials(s32 player, s32 location, u8 *materials);
s32 ListGraveyardFusionMaterials(s32 player, s32 location, u8 *materials);
void RemoveLocationFromCardList(s32 location);
u16 TestCardFlag(u32 player, u32 slot, CardFlag16 flag);

/* the number of the card at `location` */
#define NUMBER LOCATION_CARD(location).card

/* what the card with a number is */
#define IS_MONSTER(number)   CARD_STATS_IS_MONSTER(card_stats[number])
#define TYPE_OF(number)      CARD_STATS_RACE(card_stats[number])
#define ATTRIBUTE_OF(number) CARD_STATS_ATTRIBUTE(card_stats[number])
#define LEVEL_OF(number)     CARD_STATS_LEVEL(card_stats[number])
#define CATEGORY_OF(number)  CARD_STATS_CATEGORY(card_stats[number])
#define SUBTYPE_OF(number)   CARD_STATS_SUBTYPE(card_stats[number])
#define ATK_OF(number)       ((s32)CARD_STATS_ATK(card_stats[number]) * 10)
#define DEF_OF(number)       ((u16)CARD_STATS_DEF(card_stats[number]) * 10)

#define CAN_BE_REVIVED CanSpecialSummonFromGraveyard(player, location)

#define FOR_EACH(i, owner, pile) for (i = 0; i < Duelist[owner].pile##_count; i++)

/* ADD_... puts cards of a pile into the list. `condition` can use the card's `location` and `number`; in the ..._AT
   forms `location` has the given type and there is only NUMBER. */
#define ADD_ALL(owner, pile) FOR_EACH(i, owner, pile) AddLocationToCardList(Duelist[owner].pile[i])
#define ADD_IF(owner, pile, condition)                  \
    FOR_EACH(i, owner, pile) {                          \
        u16 location = Duelist[owner].pile[i];          \
        u16 number = NUMBER;                            \
        if (condition) AddLocationToCardList(location); \
    }
#define ADD_IF_AT(type, owner, pile, condition)         \
    FOR_EACH(i, owner, pile) {                          \
        type location = Duelist[owner].pile[i];         \
        if (condition) AddLocationToCardList(location); \
    }
/* the cards named by `cases` */
#define ADD_CASES(owner, pile, cases)                                                 \
    FOR_EACH(i, owner, pile) {                                                        \
        u16 location = Duelist[owner].pile[i];                                        \
        u16 number = NUMBER;                                                          \
        switch (card_number_to_id[number]) { cases AddLocationToCardList(location); } \
    }
#define ADD_CASES_AT(type, owner, pile, cases)                                        \
    FOR_EACH(i, owner, pile) {                                                        \
        type location = Duelist[owner].pile[i];                                       \
        switch (card_number_to_id[NUMBER]) { cases AddLocationToCardList(location); } \
    }
/* those of them that are not the card at `detail` */
#define ADD_ANOTHER_AT(type, owner, pile, cases)                     \
    FOR_EACH(i, owner, pile) {                                       \
        type location = Duelist[owner].pile[i];                      \
        if (location != detail) switch (card_number_to_id[NUMBER]) { \
                cases AddLocationToCardList(location);               \
            }                                                        \
    }
#define ADD_ANOTHER(owner, pile, cases) ADD_ANOTHER_AT(u32, owner, pile, cases)
/* the cards that meet `condition`, but none of those named by `cases` */
#define ADD_EXCEPT(owner, pile, condition, cases)           \
    FOR_EACH(i, owner, pile) {                              \
        u16 location = Duelist[owner].pile[i];              \
        u16 number = NUMBER;                                \
        if (condition) switch (card_number_to_id[number]) { \
                cases break;                                \
                default:                                    \
                    AddLocationToCardList(location);        \
            }                                               \
    }
#define ADD_EXCEPT_AT(type, owner, pile, condition, cases)  \
    FOR_EACH(i, owner, pile) {                              \
        type location = Duelist[owner].pile[i];             \
        if (condition) switch (card_number_to_id[NUMBER]) { \
                cases break;                                \
                default:                                    \
                    AddLocationToCardList(location);        \
            }                                               \
    }
/* the same for the effects that look for a low ATK or DEF; `cases` are the monsters whose value is not fixed */
#define ADD_WEAK(owner, pile, condition, cases)             \
    FOR_EACH(i, owner, pile) {                              \
        u16 location = Duelist[owner].pile[i];              \
        s32 number = NUMBER;                                \
        if (condition) switch (card_number_to_id[NUMBER]) { \
                cases break;                                \
                default:                                    \
                    AddLocationToCardList(location);        \
            }                                               \
    }
/* the Fusion Monsters that meet `condition`, without those only a Fusion Summon brings */
#define ADD_FUSION_MONSTERS(condition)                      \
    FOR_EACH(i, player, fusion_deck) {                      \
        u16 location = Duelist[player].fusion_deck[i];      \
        u16 number = NUMBER;                                \
        if (condition) switch (card_number_to_id[NUMBER]) { \
                FUSION_SUMMON_ONLY_CASES break;             \
                default:                                    \
                    AddToListOnce(location);                \
            }                                               \
    }
/* the Fusion Monsters of a Type whose materials `list_materials` finds */
#define ADD_FUSABLE(type, list_materials)                                                        \
    FOR_EACH(i, player, fusion_deck) {                                                           \
        u8 location = Duelist[player].fusion_deck[i];                                            \
        if (LOCATION_CARD(location).race == type && list_materials(player, location, materials)) \
            AddToListOnce(location);                                                             \
    }
/* one more card for a Skilled Magician: Buster Blader for the white one, Dark Magician for the dark one */
#define ADD_SKILLED_MAGICIANS_MONSTER(pile)                                                   \
    FOR_EACH(i, player, pile) {                                                               \
        u32 location = Duelist[player].pile[i];                                               \
        if (location != LOCATION_NONE && !IS_TOKEN_SLOT_U32(LOCATION_SLOT(location))) {       \
            switch (card_number_to_id[NUMBER]) {                                              \
                case CARD_BUSTER_BLADER:                                                      \
                    if (card == CARD_SKILLED_WHITE_MAGICIAN) AddLocationToCardList(location); \
                    break;                                                                    \
                    NAMED_DARK_MAGICIAN_CASES                                                 \
                    if (card == CARD_SKILLED_DARK_MAGICIAN) AddLocationToCardList(location);  \
                    break;                                                                    \
            }                                                                                 \
        }                                                                                     \
    }
/* the Insects, Beasts and Winged Beasts Ninjitsu Art of Transformation can bring, up to three Levels above `detail` */
#define ADD_TRANSFORMATIONS(pile)                                                        \
    FOR_EACH(i, player, pile) {                                                          \
        u32 location = Duelist[player].pile[i];                                          \
        u16 number = LOCATION_U8_CARD(location).card;                                    \
        if (LOCATION_U8_CARD(location).level < detail + 4 && !IsSpiritMonster(number) && \
            !CannotBeSpecialSummoned(number)) {                                          \
            switch (LOCATION_U8_CARD(location).race) {                                   \
                case TYPE_INSECT:                                                        \
                case TYPE_BEAST:                                                         \
                case TYPE_WINGED_BEAST:                                                  \
                    AddLocationToCardList(location);                                     \
                    break;                                                               \
            }                                                                            \
        }                                                                                \
    }

/* monsters whose ATK or DEF is not the printed one: no effect finds them by it */
#define ATK_NOT_FIXED_CASES               \
    case CARD_GRADIUS_OPTION:             \
    case CARD_ORD_5716:                   \
    case CARD_GREN_MAJU_DA_EIZA:          \
    case CARD_MEGAROCK_DRAGON:            \
    case CARD_KING_OF_THE_SKULL_SERVANTS: \
    case CARD_UFOROID_FIGHTER:            \
    case CARD_TYRANNO_INFINITY:
#define DEF_NOT_FIXED_CASES      \
    case CARD_GRADIUS_OPTION:    \
    case CARD_GREN_MAJU_DA_EIZA: \
    case CARD_LOST_GUARDIAN:     \
    case CARD_MEGAROCK_DRAGON:   \
    case CARD_UFOROID_FIGHTER:
/* Fusion Monsters only a Fusion Summon brings */
#define FUSION_SUMMON_ONLY_CASES            \
    case CARD_MASTER_OF_DRAGON_SOLDIER:     \
    case CARD_F_G_D:                        \
    case CARD_XY_DRAGON_CANNON:             \
    case CARD_XYZ_DRAGON_CANNON:            \
    case CARD_XZ_TANK_CANNON:               \
    case CARD_YZ_TANK_DRAGON:               \
    case CARD_DARK_PALADIN:                 \
    case CARD_ELEMENTAL_HERO_FLAME_WINGMAN: \
    case CARD_ELEMENTAL_HERO_THUNDER_GIANT: \
    case CARD_ELEMENTAL_HERO_SHINING_FLARE_WINGMAN:

/* what the cut card 6135 takes back */
#define CUT_6135_CASES  \
    case CARD_ORD_6097: \
    case CARD_ORD_6098: \
    case CARD_ORD_6099: \
    case CARD_ORD_6100: \
    case CARD_ORD_6101: \
    case CARD_ORD_6102: \
    case CARD_ORD_6103: \
    case CARD_ORD_6104: \
    case CARD_ORD_6105: \
    case CARD_ORD_6106: \
    case CARD_ORD_6107: \
    case CARD_ORD_6162: \
    case CARD_ORD_6164: \
    case CARD_ORD_6166: \
    case CARD_ORD_6178: \
    case CARD_ORD_6179: \
    case CARD_ORD_6238: \
    case CARD_ORD_6319: \
    case CARD_WINGED_KURIBOH_LV10:

static inline s32 HasAttribute(u32 number, enum Attribute attribute) {
    s32 has = 0;

    if (ATTRIBUTE_OF(number) == attribute) has = 1;
    return has;
}
static inline u8 LevelAt(u32 location) {
    return CARD_STATS_LEVEL(card_stats[LOCATION_CARD((u8)location).card]);
}

/* puts the cards that `card`'s effect lets `player` choose from into the card list and returns how many there are;
   `detail` narrows them down in a way that depends on the card (a location to leave out, a Level, an attribute, ...) */
s32 CountEffectCandidates(u32 player, CardId16 card, u32 detail) {
    u8 materials[128];
    s32 i, j;
    s32 ignores_toon_world = 0; /* never set */
    u16 count;
    u32 last;
    s32 keeps_toons = 0;
    s32 removes_cannons = 1;

    StartEffectCardList(EFFECT_LIST_EMPTY, 0);
    switch (card) {
        case CARD_SANGAN:
            removes_cannons = 0;
            ADD_WEAK(player, deck, ATK_OF(number) <= 1500 && IS_MONSTER(number), ATK_NOT_FIXED_CASES);
            break;
        case CARD_MASK_OF_DARKNESS:
            ADD_IF(player, graveyard, TYPE_OF(number) == TYPE_TRAP);
            break;
        case CARD_ELEGANT_EGOTIST:
            ADD_CASES(player, hand, HARPIE_LADY_CASES);
            ADD_CASES(player, deck, HARPIE_LADY_CASES);
            break;
        case CARD_TIME_WIZARD:
            ADD_CASES(player, hand, case CARD_DARK_SAGE:);
            ADD_CASES(player, deck, case CARD_DARK_SAGE:);
            break;
        case CARD_MONSTER_EYE:
            ADD_CASES(player, graveyard, NAMED_POLYMERIZATION_CASES);
            break;
        case CARD_GALE_DOGRA:
            last = 0;
            FOR_EACH(i, player, fusion_deck) {
                u16 location = Duelist[player].fusion_deck[i];

                if (last != NUMBER) AddToListOnce(location);
            }
            return GetCardListCount();
        case CARD_CYBER_STEIN:
        case CARD_SUMMONER_OF_ILLUSIONS:
            last = 0;
            FOR_EACH(i, player, fusion_deck) {
                u16 location = Duelist[player].fusion_deck[i];

                if (last != NUMBER) {
                    last = NUMBER;
                    switch (card_number_to_id[NUMBER]) {
                        FUSION_SUMMON_ONLY_CASES
                        break;
                        default:
                            AddToListOnce(location);
                            break;
                    }
                }
            }
            break;
        case CARD_THUNDER_DRAGON:
            ADD_CASES(player, deck, case CARD_THUNDER_DRAGON:);
            break;
        case CARD_MAGICIAN_OF_FAITH:
        case CARD_SPELL_REPRODUCTION:
        case CARD_DARK_MAGICIAN_OF_CHAOS:
            ADD_IF(player, graveyard, TYPE_OF(number) == TYPE_SPELL);
            break;
        case CARD_HIDDEN_BOOK_OF_SPELL:
            ADD_IF(player, graveyard,
                   TYPE_OF(number) == TYPE_SPELL && (!HIGH_HALF(detail) || location != LOW_HALF(detail)));
            break;
        case CARD_WITCH_OF_THE_BLACK_FOREST:
            removes_cannons = 0;
            ADD_WEAK(player, deck, DEF_OF(number) <= 1500 && IS_MONSTER(number), DEF_NOT_FIXED_CASES);
            break;
        case CARD_PINCH_HOPPER:
            ADD_EXCEPT(player, hand, TYPE_OF(number) == TYPE_INSECT && !CannotBeSpecialSummoned(number),
                       IS_SPIRIT_MONSTER_CASES);
            break;
        case CARD_ORD_4810:
            ADD_IF(player, hand, TYPE_OF(number) == TYPE_DRAGON);
            break;
        case CARD_POLYMERIZATION:
        case CARD_ORD_4867:
        case CARD_FUSION_GATE:
            last = 0;
            FOR_EACH(i, player, fusion_deck) {
                u8 location = Duelist[player].fusion_deck[i];

                if (last != NUMBER) {
                    last = NUMBER;
                    if (ListFusionMaterials(player, location, materials)) AddToListOnce(location);
                }
            }
            break;
        case CARD_MONSTER_REBORN:
            for (i = 0; i < 2; i++) FOR_EACH(j, i, graveyard) {
                    u16 location = Duelist[i].graveyard[j];
                    u16 number = NUMBER;

                    if (IS_MONSTER(number) && CAN_BE_REVIVED) AddLocationToCardList(location);
                }
            break;
        case CARD_GRAVEDIGGER_GHOUL:
            keeps_toons = 1;
            ADD_IF(OPPONENT(player), graveyard, IS_MONSTER(number));
            break;
        case CARD_SOUL_RELEASE:
            keeps_toons = 1;
            ADD_ALL(player, graveyard);
            ADD_ALL(OPPONENT(player), graveyard);
            break;
        case CARD_FUSION_SAGE:
            ADD_CASES(player, deck, NAMED_POLYMERIZATION_CASES);
            break;
        case CARD_PAINFUL_CHOICE:
            keeps_toons = 1;
            FOR_EACH(i, player, deck) {
                u16 location = Duelist[player].deck[i];
                s32 is_new = 1;

                for (j = 0; j < EffectContext.handler_value && is_new; j++)
                    if (location == EffectContext.handler_cards[j]) is_new = 0;
                if (is_new) AddLocationToCardList(location);
            }
            break;
        case CARD_ORD_4985:
            ADD_IF(OPPONENT(player), graveyard, TYPE_OF(number) == TYPE_SPELL);
            break;
        case CARD_GIANT_RAT:
        case CARD_UFO_TURTLE:
        case CARD_SHINING_ANGEL:
        case CARD_MOTHER_GRIZZLY:
        case CARD_FLYING_KAMAKIRI_1:
        case CARD_MYSTIC_TOMATO:
            FOR_EACH(i, player, deck) {
                u16 location = Duelist[player].deck[i];
                u16 number = NUMBER;

                if (IS_MONSTER(number) && ATK_OF(number) <= 1500) {
                    s32 fits = 0;

                    switch (card) {
                        case CARD_GIANT_RAT:
                            fits = HasAttribute(number, ATTR_EARTH);
                            break;
                        case CARD_UFO_TURTLE:
                            fits = HasAttribute(number, ATTR_FIRE);
                            break;
                        case CARD_SHINING_ANGEL:
                            fits = HasAttribute(number, ATTR_LIGHT);
                            break;
                        case CARD_MOTHER_GRIZZLY:
                            fits = HasAttribute(number, ATTR_WATER);
                            break;
                        case CARD_FLYING_KAMAKIRI_1:
                            fits = HasAttribute(number, ATTR_WIND);
                            break;
                        case CARD_MYSTIC_TOMATO:
                            fits = HasAttribute(number, ATTR_DARK);
                            break;
                    }
                    if (CannotBeSpecialSummoned(number)) fits = 0;
                    switch (card_number_to_id[number]) {
                        IS_SPIRIT_MONSTER_CASES
                        ATK_NOT_FIXED_CASES
                        fits = 0;
                        break;
                    }
                    if (fits) AddLocationToCardList(location);
                }
            }
            break;
        case CARD_PYRAMID_TURTLE:
            ADD_WEAK(player, deck,
                     TYPE_OF(number) == TYPE_ZOMBIE && DEF_OF(number) <= 2000 &&
                         !CannotBeSpecialSummoned(number),
                     DEF_NOT_FIXED_CASES);
            break;
        case CARD_SENJU_OF_THE_THOUSAND_HANDS:
            ADD_IF(player, deck, IS_MONSTER(number) && CATEGORY_OF(number) == CATEGORY_RITUAL);
            break;
        case CARD_GIANT_GERM:
        case CARD_NIMBLE_MOMONGA:
        case CARD_BUBONIC_VERMIN:
        case CARD_TROOP_DRAGON:
            ADD_IF(player, deck, card_number_to_id[number] == card);
            break;
        case CARD_SONIC_BIRD:
            ADD_IF(player, deck, TYPE_OF(number) == TYPE_SPELL && SUBTYPE_OF(number) == SUBTYPE_RITUAL);
            break;
        case CARD_THE_SHALLOW_GRAVE:
        case CARD_PREMATURE_BURIAL:
        case CARD_CALL_OF_THE_HAUNTED:
        case CARD_GILASAURUS:
        case CARD_THE_CREATOR:
            ADD_IF_AT(u16, player, graveyard, IS_MONSTER(NUMBER) && CAN_BE_REVIVED);
            break;
        case CARD_ORD_4923:
            ADD_IF(player, graveyard, IS_MONSTER(number) && CAN_BE_REVIVED && location != detail);
            break;
        case CARD_BACKUP_SOLDIER:
            removes_cannons = 0;
            ADD_IF(player, graveyard,
                   IS_MONSTER(number) && ATK_OF(number) <= 1500 && !IsEffectMonster(number));
            break;
        case CARD_BIRDFACE:
            ADD_CASES(player, deck, NAMED_HARPIE_LADY_CASES);
            break;
        case CARD_DARK_SAGE:
            ADD_IF(player, deck, TYPE_OF(number) == TYPE_SPELL);
            break;
        case CARD_REINFORCEMENT_OF_THE_ARMY:
            removes_cannons = 0;
            ADD_IF(player, deck, TYPE_OF(number) == TYPE_WARRIOR && LEVEL_OF(number) <= 4);
            break;
        case CARD_THE_WARRIOR_RETURNING_ALIVE:
            removes_cannons = 0;
            ADD_IF(player, graveyard,
                   TYPE_OF(number) == TYPE_WARRIOR && CATEGORY_OF(number) != CATEGORY_FUSION);
            break;
        case CARD_DARK_MAGIC_CURTAIN:
            ADD_CASES(player, deck, NAMED_DARK_MAGICIAN_CASES);
            break;
        case CARD_BERFOMET:
            ADD_CASES(player, deck, case CARD_GAZELLE_THE_KING_OF_MYTHICAL_BEASTS:);
            break;
        case CARD_CHIMERA_THE_FLYING_MYTHICAL_BEAST:
            ADD_CASES(player, graveyard, case CARD_GAZELLE_THE_KING_OF_MYTHICAL_BEASTS : case CARD_BERFOMET:);
            break;
        case CARD_CONFISCATION:
        case CARD_THE_FORCEFUL_SENTRY:
        case CARD_SPIRITUAL_WATER_ART_AOI:
            removes_cannons = 0;
            ADD_ALL(OPPONENT(player), hand);
            break;
        case CARD_DUST_TORNADO:
            FOR_EACH(i, player, hand) {
                u32 location = Duelist[player].hand[i];

                switch (LOCATION_CARD(location).race) {
                    case TYPE_TRAP:
                    case TYPE_SPELL:
                        switch (card_number_to_id[NUMBER]) {
                            case CARD_SPIRIT_MESSAGE_I:
                            case CARD_SPIRIT_MESSAGE_N:
                            case CARD_SPIRIT_MESSAGE_A:
                            case CARD_SPIRIT_MESSAGE_L:
                            case CARD_THE_THIRD_SARCOPHAGUS:
                            case CARD_THE_SECOND_SARCOPHAGUS:
                                break;
                            default:
                                if (HasZoneForSpellTrap(player, NUMBER)) AddLocationToCardList(location);
                                break;
                        }
                        break;
                }
            }
            break;
        case CARD_ORD_5131:
            ADD_IF(player, deck,
                   TYPE_OF(number) == TYPE_INSECT && LEVEL_OF(number) == detail &&
                       !CannotBeSpecialSummoned(number));
            break;
        case CARD_ORD_5109:
            ADD_IF(player, graveyard,
                   IS_MONSTER(number) &&
                       TestCardFlag(LOCATION_PLAYER(location), LOCATION_SLOT(location), CARD_FLAG_UNK_5) &&
                       card_number_to_id[number] != CARD_ORD_5489);
            break;
        case CARD_ORD_5202:
            ADD_IF(player, graveyard,
                   TYPE_OF(number) == TYPE_SPELL &&
                       TestCardFlag(LOCATION_PLAYER(location), LOCATION_SLOT(location), CARD_FLAG_UNK_6));
            break;
        case CARD_KYCOO_THE_GHOST_DESTROYER:
        case CARD_DARK_BLADE_THE_DRAGON_KNIGHT:
            ADD_IF(OPPONENT(player), graveyard, IS_MONSTER(number));
            break;
        case CARD_BAZOO_THE_SOUL_EATER:
            keeps_toons = 1;
            ADD_IF(player, graveyard, IS_MONSTER(number));
            break;
        case CARD_ORD_5222:
            ADD_IF(player, graveyard, TYPE_OF(number) == TYPE_FIEND);
            break;
        case CARD_SOUL_OF_PURITY_AND_LIGHT:
        case CARD_SPIRIT_OF_FLAMES:
        case CARD_AQUA_SPIRIT:
        case CARD_THE_ROCK_SPIRIT:
        case CARD_GARUDA_THE_WIND_SPIRIT:
        case CARD_INFERNO:
        case CARD_FENRIR:
        case CARD_GIGANTES:
        case CARD_SILPHEED:
        case CARD_CHAOS_SORCERER:
        case CARD_BLACK_LUSTER_SOLDIER_ENVOY_OF_THE_BEGINNING:
        case CARD_CHAOS_EMPEROR_DRAGON_ENVOY_OF_THE_END:
            ADD_IF_AT(u16, player, graveyard, IS_MONSTER(NUMBER) && CardHasAttribute(location, detail));
            break;
        case CARD_SUPPLY:
            ADD_IF(player, graveyard, TestCardFlagAt(location, CARD_FLAG_UNK_4));
            break;
        case CARD_ORD_5264:
            ADD_IF(player, graveyard, IS_MONSTER(number));
            break;
        case CARD_DESTINY_BOARD:
            ADD_IF(player, deck, card_number_to_id[number] == detail);
            ADD_IF(player, hand, card_number_to_id[number] == detail);
            break;
        case CARD_CATHEDRAL_OF_NOBLES:
            ADD_EXCEPT_AT(u16, player, hand, IS_MONSTER(NUMBER) && !CannotBeSpecialSummoned(NUMBER),
                          IS_SPIRIT_MONSTER_CASES);
            ADD_EXCEPT_AT(u16, player, deck, IS_MONSTER(NUMBER) && !CannotBeSpecialSummoned(NUMBER),
                          IS_SPIRIT_MONSTER_CASES);
            FOR_EACH(i, player, fusion_deck) {
                u16 location = Duelist[player].fusion_deck[i];

                switch (card_number_to_id[NUMBER]) {
                    FUSION_SUMMON_ONLY_CASES
                    break;
                    default:
                        AddToListOnce(location);
                        break;
                }
            }
            break;
        case CARD_FOOLISH_BURIAL:
            ADD_IF_AT(u16, player, deck, IS_MONSTER(NUMBER));
            break;
        case CARD_MIRACLE_DIG:
            ADD_IF(player, removed, IS_MONSTER(number));
            break;
        case CARD_ORD_5306:
            ADD_IF(player, deck, card_number_to_id[number] == card);
            break;
        case CARD_KELDO:
            removes_cannons = 0;
            ADD_ALL(OPPONENT(player), graveyard);
            break;
        case CARD_DES_FERAL_IMP:
            removes_cannons = 0;
            ADD_ALL(player, graveyard);
            break;
        case CARD_AGIDO:
            FOR_EACH(i, player, graveyard) {
                u16 location = Duelist[player].graveyard[i];
                u16 number = NUMBER;

                if (TYPE_OF(number) == TYPE_FAIRY && CAN_BE_REVIVED) {
                    if (detail == 6) {
                        if (LEVEL_OF(number) >= 6) AddLocationToCardList(location);
                    } else if (LEVEL_OF(number) == detail) AddLocationToCardList(location);
                }
            }
            break;
        case CARD_DISAPPEAR:
            keeps_toons = 1;
            ADD_ALL(OPPONENT(player), graveyard);
            break;
        case CARD_ORD_5425:
            ADD_IF(player, deck, TYPE_OF(number) == TYPE_SPELL);
            break;
        case CARD_TOON_TABLE_OF_CONTENTS:
            ADD_CASES_AT(u16, player, deck, TOON_CASES);
            return GetCardListCount();
        case CARD_HIDDEN_SOLDIER:
            ADD_IF_AT(u16, player, hand,
                      LOCATION_CARD(location).race <= TYPE_REPTILE && CardHasAttribute(location, ATTR_DARK) &&
                          LOCATION_CARD(location).level <= 4u && !CannotBeSpecialSummoned(NUMBER));
            break;
        case CARD_GRAVEKEEPERS_SPY:
            FOR_EACH(i, player, deck) {
                u16 location = Duelist[player].deck[i];

                switch (card_number_to_id[NUMBER]) {
                    GRAVEKEEPERS_MONSTER_CASES
                    if (ATK_OF(NUMBER) <= 1500) AddLocationToCardList(location);
                    break;
                }
            }
            break;
        case CARD_TERRAFORMING:
            ADD_IF(player, deck, TYPE_OF(number) == TYPE_SPELL && SUBTYPE_OF(number) == SUBTYPE_FIELD);
            break;
        case CARD_METAMORPHOSIS:
            ADD_FUSION_MONSTERS(LevelAt(location) == detail);
            break;
        case CARD_XY_DRAGON_CANNON:
        case CARD_XYZ_DRAGON_CANNON:
        case CARD_XZ_TANK_CANNON:
        case CARD_YZ_TANK_DRAGON:
            removes_cannons = 0;
            FOR_EACH(i, player, fusion_deck) {
                u16 location = Duelist[player].fusion_deck[i];
                u16 number = NUMBER;

                if (HasDragonCannonMaterials(player, number)) AddToListOnce(location);
            }
            break;
        case CARD_KINGS_KNIGHT:
            ADD_CASES_AT(u32, player, deck, case CARD_JACKS_KNIGHT:);
            break;
        case CARD_DECAYED_COMMANDER:
            ADD_CASES_AT(u32, player, hand, case CARD_ZOMBIE_TIGER:);
            break;
        case CARD_VAMPIRE_ORCHIS:
            ADD_CASES_AT(u32, player, hand, case CARD_DES_DENDLE:);
            break;
        case CARD_PALADIN_OF_WHITE_DRAGON:
            ADD_CASES_AT(u32, player, deck, case CARD_BLUE_EYES_WHITE_DRAGON:);
            ADD_CASES_AT(u32, player, hand, case CARD_BLUE_EYES_WHITE_DRAGON:);
            break;
        case CARD_AUTONOMOUS_ACTION_UNIT:
            ADD_IF(OPPONENT(player), graveyard, IS_MONSTER(number) && CAN_BE_REVIVED);
            break;
        case CARD_SKILLED_WHITE_MAGICIAN:
        case CARD_SKILLED_DARK_MAGICIAN:
            ADD_SKILLED_MAGICIANS_MONSTER(hand);
            ADD_SKILLED_MAGICIANS_MONSTER(deck);
            ADD_SKILLED_MAGICIANS_MONSTER(graveyard);
            break;
        case CARD_APPRENTICE_MAGICIAN:
            ADD_IF_AT(u16, player, deck,
                      LOCATION_CARD(location).level <= 2u &&
                          LOCATION_CARD(location).race == TYPE_SPELLCASTER &&
                          !CannotBeSpecialSummoned(NUMBER));
            break;
        case CARD_MAGICAL_SCIENTIST:
            ADD_FUSION_MONSTERS(LEVEL_OF(number) <= 6);
            break;
        case CARD_EMBLEM_OF_DRAGON_DESTROYER:
            ADD_IF(player, deck, card_number_to_id[number] == CARD_BUSTER_BLADER);
            ADD_IF(player, graveyard, card_number_to_id[number] == CARD_BUSTER_BLADER);
            break;
        case CARD_MIRACLE_RESTORING:
            ADD_CASES_AT(u16, player, graveyard, NAMED_DARK_MAGICIAN_CASES case CARD_BUSTER_BLADER:);
            break;
        case CARD_DARK_FLARE_KNIGHT:
            ADD_IF(player, deck, card_number_to_id[number] == CARD_MIRAGE_KNIGHT);
            ADD_IF(player, hand, card_number_to_id[number] == CARD_MIRAGE_KNIGHT);
            break;
        case CARD_KNIGHTS_TITLE:
            ADD_IF(player, hand, card_number_to_id[number] == CARD_DARK_MAGICIAN_KNIGHT);
            ADD_IF(player, graveyard, card_number_to_id[number] == CARD_DARK_MAGICIAN_KNIGHT);
            ADD_IF(player, deck, card_number_to_id[number] == CARD_DARK_MAGICIAN_KNIGHT);
            break;
        case CARD_SAGES_STONE:
            ADD_CASES_AT(u16, player, deck, NAMED_DARK_MAGICIAN_CASES);
            ADD_CASES_AT(u16, player, hand, NAMED_DARK_MAGICIAN_CASES);
            break;
        case CARD_IRON_BLACKSMITH_KOTETSU:
            FOR_EACH(i, player, deck) {
                u32 location = Duelist[player].deck[i];
                u16 number = NUMBER;

                if (TYPE_OF(number) == TYPE_SPELL && SUBTYPE_OF(number) == SUBTYPE_EQUIP)
                    AddLocationToCardList(location);
            }
            break;
        case CARD_RAY_OF_HOPE:
            removes_cannons = 0;
            ADD_IF_AT(u16, player, graveyard, IS_MONSTER(NUMBER) && CardHasAttribute(location, ATTR_LIGHT));
            break;
        case CARD_WITCH_DOCTOR_OF_CHAOS:
            for (i = 0; i < 2; i++) FOR_EACH(j, i, graveyard) {
                    u16 location = Duelist[i].graveyard[j];
                    u16 number = NUMBER;

                    if (IS_MONSTER(number)) AddLocationToCardList(location);
                }
            break;
        case CARD_RECYCLE:
            FOR_EACH(i, player, graveyard) {
                u16 location = Duelist[player].graveyard[i];

                switch (LOCATION_CARD(location).race) {
                    case TYPE_TRAP:
                    case TYPE_SPELL:
                        AddLocationToCardList(location);
                        break;
                }
            }
            break;
        case CARD_PRIMAL_SEED:
            removes_cannons = 0;
            ADD_IF(player, removed, location != EffectContext.handler_cards[0]);
            break;
        case CARD_DIMENSION_DISTORTION:
        case CARD_D_D_M_DIFFERENT_DIMENSION_MASTER:
            removes_cannons = 0;
            ADD_IF(player, removed, IS_MONSTER(number) && CAN_BE_REVIVED);
            break;
        case CARD_THE_THING_IN_THE_CRATER:
            ADD_EXCEPT(player, hand,
                       LOCATION_CARD(location).race == TYPE_PYRO && !CannotBeSpecialSummoned(number),
                       IS_SPIRIT_MONSTER_CASES);
            break;
        case CARD_MANJU_OF_THE_TEN_THOUSAND_HANDS:
            FOR_EACH(i, player, deck) {
                u16 location = Duelist[player].deck[i];
                u16 number = NUMBER;
                s32 fits = 0;

                if (TYPE_OF(number) == TYPE_SPELL && SUBTYPE_OF(number) == SUBTYPE_RITUAL) fits = 1;
                if (IS_MONSTER(number) && CATEGORY_OF(number) == CATEGORY_RITUAL) fits = 1;
                if (fits) AddLocationToCardList(location);
            }
            break;
        case CARD_DEDICATION_THROUGH_LIGHT_AND_DARKNESS:
            ADD_IF(player, hand, card_number_to_id[number] == CARD_DARK_MAGICIAN_OF_CHAOS);
            ADD_IF(player, graveyard, card_number_to_id[number] == CARD_DARK_MAGICIAN_OF_CHAOS);
            ADD_IF(player, deck, card_number_to_id[number] == CARD_DARK_MAGICIAN_OF_CHAOS);
            break;
        case CARD_SALVAGE:
            removes_cannons = 0;
            ADD_IF(player, graveyard,
                   ATK_OF(number) <= 1500 && ATTRIBUTE_OF(number) == ATTR_WATER && IS_MONSTER(number));
            break;
        case CARD_ULTRA_EVOLUTION_PILL:
            ADD_IF(player, hand, TYPE_OF(number) == TYPE_DINOSAUR);
            break;
        case CARD_LIGHT_OF_JUDGMENT:
            for (i = 0; i <= 10; i++)
                if (DUEL_FIELD->select.field[OPPONENT(player)][i] != LOCATION_NONE)
                    AddLocationToCardList(DUEL_FIELD->select.field[OPPONENT(player)][i]);
            ADD_ALL(OPPONENT(player), hand);
            break;
        case CARD_NINJITSU_ART_OF_TRANSFORMATION:
            ADD_TRANSFORMATIONS(hand);
            ADD_TRANSFORMATIONS(deck);
            break;
        case CARD_BECKONING_LIGHT:
            ADD_IF_AT(u16, player, graveyard,
                      IS_MONSTER(NUMBER) && CATEGORY_OF(NUMBER) != CATEGORY_FUSION &&
                          CardHasAttribute(location, ATTR_LIGHT));
            break;
        case CARD_SPIRIT_OF_THE_PHARAOH:
            ADD_IF(player, graveyard,
                   LEVEL_OF(number) <= 2 && TYPE_OF(number) == TYPE_ZOMBIE &&
                       CATEGORY_OF(number) == CATEGORY_NORMAL);
            break;
        case CARD_ASWAN_APPARITION:
            ADD_IF_AT(u32, player, graveyard, TYPE_OF(NUMBER) == TYPE_TRAP);
            break;
        case CARD_NUBIAN_GUARD:
            ADD_IF_AT(u32, player, graveyard,
                      TYPE_OF(NUMBER) == TYPE_SPELL && SUBTYPE_OF(NUMBER) == SUBTYPE_CONTINUOUS);
            break;
        case CARD_SPIRIT_CALLER:
            ADD_IF_AT(u32, player, graveyard,
                      IS_MONSTER(NUMBER) && CATEGORY_OF(NUMBER) == CATEGORY_NORMAL && LEVEL_OF(NUMBER) <= 3 &&
                          CAN_BE_REVIVED);
            break;
        case CARD_SOUL_REVERSAL:
            ADD_IF_AT(u32, player, graveyard, IsFlipEffectMonster(NUMBER));
            break;
        case CARD_THE_FIRST_SARCOPHAGUS:
            ADD_IF(player, deck, card_number_to_id[number] == detail);
            ADD_IF(player, hand, card_number_to_id[number] == detail);
            break;
        case CARD_SOUL_RESURRECTION:
        case CARD_DARK_FACTORY_OF_MASS_PRODUCTION:
            ADD_IF(player, graveyard, IS_MONSTER(number) && CATEGORY_OF(number) == CATEGORY_NORMAL);
            break;
        case CARD_PETEN_THE_DARK_CLOWN:
            ADD_ANOTHER(player, deck, case CARD_PETEN_THE_DARK_CLOWN:);
            ADD_ANOTHER(player, hand, case CARD_PETEN_THE_DARK_CLOWN:);
            break;
        case CARD_THEINEN_THE_GREAT_SPHINX:
            ADD_CASES_AT(u8, player, hand, case CARD_THEINEN_THE_GREAT_SPHINX:);
            ADD_CASES_AT(u8, player, deck, case CARD_THEINEN_THE_GREAT_SPHINX:);
            break;
        case CARD_ORD_6101:
            ADD_CASES_AT(u8, player, hand, case CARD_ORD_6102:);
            ADD_CASES_AT(u8, player, deck, case CARD_ORD_6102:);
            break;
        case CARD_HOWLING_INSECT:
            ADD_WEAK(player, deck,
                     TYPE_OF(number) == TYPE_INSECT && ATK_OF(number) <= 1500 &&
                         !CannotBeSpecialSummoned(number),
                     ATK_NOT_FIXED_CASES);
            break;
        case CARD_MASKED_DRAGON:
            ADD_WEAK(player, deck,
                     TYPE_OF(number) == TYPE_DRAGON && ATK_OF(number) <= 1500 &&
                         !CannotBeSpecialSummoned(number),
                     ATK_NOT_FIXED_CASES);
            break;
        case CARD_ORD_6135:
            ADD_CASES_AT(u16, player, graveyard, CUT_6135_CASES);
            break;
        case CARD_GREEN_GADGET:
        case CARD_RED_GADGET:
        case CARD_YELLOW_GADGET:
            ADD_IF_AT(u32, player, deck, card_number_to_id[NUMBER] == detail);
            break;
        case CARD_MONSTER_REINCARNATION:
            removes_cannons = 0;
            keeps_toons = 1;
            ADD_IF_AT(u16, player, graveyard, IS_MONSTER(NUMBER) && CATEGORY_OF(NUMBER) != CATEGORY_FUSION);
            break;
        case CARD_HYENA:
            ADD_CASES_AT(u16, player, deck, case CARD_HYENA:);
            break;
        case CARD_A_FEATHER_OF_THE_PHOENIX:
            ADD_ALL(player, graveyard);
            break;
        case CARD_RELEASE_RESTRAINT:
            ADD_CASES_AT(u32, player, deck, case CARD_GEARFRIED_THE_SWORDMASTER:);
            ADD_CASES_AT(u32, player, hand, case CARD_GEARFRIED_THE_SWORDMASTER:);
            break;
        case CARD_FULFILLMENT_OF_THE_CONTRACT:
            ADD_IF(player, graveyard, IsRitualMonster(number) && CAN_BE_REVIVED);
            break;
        case CARD_RE_FUSION:
            ADD_IF(player, graveyard, IsFusionMonster(number) && CAN_BE_REVIVED);
            break;
        case CARD_MEGAROCK_DRAGON:
            ADD_IF_AT(u32, player, graveyard, LOCATION_CARD(location).race == TYPE_ROCK);
            break;
        case CARD_KING_OF_THE_SKULL_SERVANTS:
            ADD_ANOTHER_AT(u16, player, graveyard, SKULL_SERVANT_CASES);
            break;
        case CARD_BATTERY_CHARGER:
            ADD_CASES_AT(u16, player, graveyard, case CARD_BATTERYMAN_AA : case CARD_BATTERYMAN_C:);
            break;
        case CARD_HERO_SIGNAL:
            ADD_CASES_AT(u8, player, hand, ELEMENTAL_HERO_CASES if (LOCATION_CARD(location).level <= 4u));
            ADD_CASES_AT(u8, player, deck, ELEMENTAL_HERO_CASES if (LOCATION_CARD(location).level <= 4u));
            break;
        case CARD_ROCK_BOMBARDMENT:
            ADD_IF_AT(u16, player, deck, TYPE_OF(NUMBER) == TYPE_ROCK);
            break;
        case CARD_UFOROID:
            ADD_WEAK(player, deck,
                     TYPE_OF(number) == TYPE_MACHINE && ATK_OF(number) <= 1500 &&
                         !CannotBeSpecialSummoned(number),
                     ATK_NOT_FIXED_CASES);
            break;
        case CARD_WROUGHTWEILER:
            FOR_EACH(i, player, graveyard) {
                u16 location = Duelist[player].graveyard[i];

                switch (card_number_to_id[NUMBER]) {
                    ELEMENTAL_HERO_CASES
                    if (detail & 1) AddLocationToCardList(location);
                    break;
                    NAMED_POLYMERIZATION_CASES
                    if (detail & 2) AddLocationToCardList(location);
                    break;
                }
            }
            break;
        case CARD_POWER_BOND:
            ADD_FUSABLE(TYPE_MACHINE, ListFusionMaterials);
            break;
        case CARD_TRANSCENDENT_WINGS:
            ADD_CASES_AT(u16, player, hand, case CARD_WINGED_KURIBOH_LV10:);
            ADD_CASES_AT(u16, player, deck, case CARD_WINGED_KURIBOH_LV10:);
            break;
        case CARD_BUBBLE_SHUFFLE:
            ADD_CASES_AT(u8, player, hand, ELEMENTAL_HERO_CASES);
            break;
        case CARD_DES_FROG:
            ADD_CASES_AT(u8, player, hand, case CARD_DES_FROG:);
            ADD_CASES_AT(u8, player, deck, case CARD_DES_FROG:);
            break;
        case CARD_T_A_D_P_O_L_E:
            ADD_CASES_AT(u8, player, deck, case CARD_T_A_D_P_O_L_E:);
            break;
        case CARD_FUSION_RECOVERY:
            FOR_EACH(i, player, graveyard) {
                u16 location = Duelist[player].graveyard[i];

                if (TestCardFlagAt(location, CARD_FLAG_UNK_4) && detail & 1) AddLocationToCardList(location);
                switch (card_number_to_id[NUMBER]) {
                    NAMED_POLYMERIZATION_CASES
                    if (detail & 2) AddLocationToCardList(location);
                    break;
                }
            }
            break;
        case CARD_MIRACLE_FUSION:
            FOR_EACH(i, player, fusion_deck) {
                u8 location = Duelist[player].fusion_deck[i];

                switch (card_number_to_id[NUMBER]) {
                    ELEMENTAL_HERO_CASES
                    if (ListGraveyardFusionMaterials(player, location, materials)) AddToListOnce(location);
                    break;
                }
            }
            break;
        case CARD_DRAGONS_MIRROR:
            ADD_FUSABLE(TYPE_DRAGON, ListGraveyardFusionMaterials);
            break;
        case CARD_SPIRITUAL_EARTH_ART_KUROGANE:
            ADD_IF_AT(u32, player, graveyard,
                      IS_MONSTER(NUMBER) && LOCATION_CARD(location).level <= 4u &&
                          CardHasAttribute(location, ATTR_EARTH) && location != detail && CAN_BE_REVIVED);
            break;
        case CARD_A_RIVAL_APPEARS:
            ADD_IF_AT(s32, player, hand,
                      CanBeSpecialSummonedByEffect(player, location) &&
                          LOCATION_CARD(detail).level == LOCATION_CARD(location).level);
            break;
        case CARD_WASTELAND_AMAZON:
            ADD_WEAK(player, deck,
                     TYPE_OF(number) == TYPE_WARRIOR && ATTRIBUTE_OF(number) == ATTR_EARTH &&
                         ATK_OF(number) <= 1500 && !CannotBeSpecialSummoned(number),
                     ATK_NOT_FIXED_CASES);
            break;
    }
    if (!GetCardListCount()) return 0;
    count = CountFaceUpCards(player, CARD_TOON_WORLD, LOCATION_NONE);
    if ((ignores_toon_world || !count) && !keeps_toons) {
        for (i = 0; i < GetCardListCount();) {
            s32 location = GetCardListLocation(i);

            switch (GetToonClass(NUMBER)) {
                case 1:
                case 2:
                    RemoveLocationFromCardList(location);
                    break;
                default:
                    i++;
                    break;
            }
        }
    }
    if (removes_cannons) {
        for (i = 0; i < GetCardListCount();) {
            s32 location = GetCardListLocation(i);

            switch (card_number_to_id[NUMBER]) {
                case CARD_XY_DRAGON_CANNON:
                case CARD_XYZ_DRAGON_CANNON:
                case CARD_XZ_TANK_CANNON:
                case CARD_YZ_TANK_DRAGON:
                    RemoveLocationFromCardList(location);
                    break;
                default:
                    i++;
                    break;
            }
        }
    }
    return GetCardListCount();
}
