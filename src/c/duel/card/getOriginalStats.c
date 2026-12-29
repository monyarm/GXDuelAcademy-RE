#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardStats.h"
#include "structs/Duelist.h"
#include "structs/TokenRecord.h"

extern const struct TokenRecord token_records_lookup[];

u16 TestCardFlagAt(u32 location, enum CardFlag flag);
s32 HalfRoundedUp(s32 value);

/* the card the stats are asked of */
#define THE_CARD   LOCATION_CARD(location)
#define ITS_PLAYER Duelist[LOCATION_PLAYER(THE_CARD.zone)]

#define SET_STATS(atk_value, def_value) \
    if (atk) *atk = atk_value;          \
    if (def) *def = def_value

/* a Trap Card that is a monster while it lies face up in a Monster Zone; effect_value is 255 when it is not one */
#define TRAP_MONSTER_STATS(atk_value, def_value)                \
    if ((u8)THE_CARD.effect_value != 255 && THE_CARD.face_up) { \
        SET_STATS(atk_value, def_value);                        \
    } else {                                                    \
        SET_STATS(0, 0);                                        \
        return;                                                 \
    }                                                           \
    break

/* the ATK and DEF a card starts from with its own text and Megamorph, before other effects; atk or def may be NULL */
void GetOriginalStats(s32 location, s32 *atk, s32 *def) {
    s32 i, count, n;
    s32 one, other;

    if (location == LOCATION_NONE) return;
    if (IS_TOKEN_SLOT_U32(LOCATION_SLOT(location))) {
        u32 token = THE_CARD.card - 1;

        if (atk) *atk = token_records_lookup[token].atk;
        if (def) *def = token_records_lookup[token].def;
        return;
    }
    switch (CARD_STATS_RACE(card_stats[THE_CARD.card])) {
        case TYPE_SPELL:
            SET_STATS(0, 0);
            return;
        case TYPE_TRAP:
            switch (card_number_to_id[THE_CARD.card]) {
                case CARD_EMBODIMENT_OF_APOPHIS:
                    TRAP_MONSTER_STATS(1600, 1800);
                case CARD_METAL_REFLECT_SLIME:
                    TRAP_MONSTER_STATS(0, 3000);
                case CARD_ORD_5935:
                    TRAP_MONSTER_STATS(1800, 500);
                case CARD_RED_GADGET_STRONGHOLD:
                    TRAP_MONSTER_STATS(0, 2000);
            }
            break;
        default:
            if (atk) *atk = CARD_STATS_ATK(card_stats[THE_CARD.card]) * 10;
            if (def) *def = CARD_STATS_DEF(card_stats[THE_CARD.card]) * 10;
            switch (card_number_to_id[THE_CARD.card]) {
                case CARD_KARATE_MAN:
                    if (atk && LOCATION_SLOT(THE_CARD.zone) == ZONE_MONSTER && THE_CARD.face_up &&
                        !TestCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT))
                        *atk *= 2;
                    break;
                case CARD_LOST_GUARDIAN:
                    if (def) {
                        count = 0;
                        for (i = 0; i < ITS_PLAYER.removed_count; i++)
                            if (CARD_STATS_RACE(card_stats[LOCATION_CARD(ITS_PLAYER.removed[i]).card]) ==
                                TYPE_ROCK)
                                count++;
                        *def = count * 700;
                    }
                    break;
                case CARD_MEGAROCK_DRAGON:
                    if (atk) *atk = THE_CARD.effect_value * 700;
                    if (def) *def = THE_CARD.effect_value * 700;
                    break;
                case CARD_KING_OF_THE_SKULL_SERVANTS:
                    if (atk) {
                        count = 0;
                        for (i = 0; i < ITS_PLAYER.graveyard_count; i++)
                            switch (card_number_to_id[LOCATION_CARD(ITS_PLAYER.graveyard[i]).card]) {
                                case CARD_SKULL_SERVANT:
                                case CARD_KING_OF_THE_SKULL_SERVANTS:
                                    count++;
                            }
                        *atk = count * 1000;
                    }
                    break;
                case CARD_UFOROID_FIGHTER: {
                    u32 first = (u8)THE_CARD.effect_value;
                    u32 second = HIGH_BYTE(THE_CARD.effect_value);

                    if (first != LOCATION_NONE && !IS_TOKEN_SLOT_U32(LOCATION_SLOT(first)) &&
                        second != LOCATION_NONE && !IS_TOKEN_SLOT_U32(LOCATION_SLOT(second))) {
                        GetOriginalStats(first, &one, 0);
                        GetOriginalStats(second, &other, 0);
                        if (atk) *atk = one + other;
                        if (def) *def = one + other;
                    }
                    break;
                }
                case CARD_TYRANNO_INFINITY:
                    if (atk) {
                        n = 0;
                        for (i = 0; i < ITS_PLAYER.removed_count; i++)
                            if (CARD_STATS_RACE(card_stats[LOCATION_CARD(ITS_PLAYER.removed[i]).card]) ==
                                TYPE_DINOSAUR)
                                n++;
                        *atk = n * 1000;
                    }
                    break;
            }
            break;
    }
    for (i = 0; i < THE_CARD.linked_by_count; i++) {
        u16 equip = (u8)THE_CARD.linked_by[i];
        u32 kind = LINK_KIND(THE_CARD.linked_by[i]);
        u32 player = LOCATION_PLAYER(LOCATION_CARD(equip).zone);

        switch ((s32)kind) {
            case CARD_LINK_EQUIP:
            case CARD_LINK_UNION:
                if (!TestCardFlagAt(equip, CARD_FLAG_NEGATED) &&
                    card_number_to_id[LOCATION_CARD(equip).card] == CARD_MEGAMORPH) {
                    if ((u32)Duelist[player].life_points < Duelist[1 - player].life_points) *atk *= 2;
                    if ((u32)Duelist[player].life_points > Duelist[1 - player].life_points)
                        *atk = HalfRoundedUp(*atk);
                }
                break;
        }
    }
}
