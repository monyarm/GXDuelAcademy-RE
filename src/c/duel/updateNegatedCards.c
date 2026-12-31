#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

u16 TestCardFlagAt(u32 location, enum CardFlag flag);
void QueueActionParams(enum Action action, u32 a, u32 b);
void CleanupCardActions(void);
void ProcessCardActions(void);
void ChangeNegatedCardEffect(u32 location, u32 negated, u16 *occupied);

/* what the negating cards on the field negate */
enum Negates
{
    NEGATES_SPELLS = MASK_BIT(0),
    NEGATES_TRAPS = MASK_BIT(1),
    NEGATES_EQUIPS = MASK_BIT(2),
};
typedef enum Negates Negates16 __attribute__((mode(HI)));

#define ACTIVATED_ORDER(location) LOCATION_CARD(location).activated_order

#define IS_FACE_UP_CARD(location)                                                \
    (location != LOCATION_NONE && !IS_TOKEN_SLOT_U32(LOCATION_SLOT(location)) && \
     LOCATION_CARD(location).face_up)

#define ADD_NEGATING_CARD(location) \
    cards[count] = location;        \
    count++;

/* a card's location and, as the high byte, whether it becomes negated */
#define ADD_CHANGE(location, negated)                        \
    {                                                        \
        changes[change_count] = HALFWORD(location, negated); \
        change_count++;                                      \
    }

#define NEGATE_OR_RESTORE(location)           \
    if (negate) {                             \
        if (!negated) ADD_CHANGE(location, 1) \
    } else if (negated) ADD_CHANGE(location, 0)

#define IS_TRAP(location) (CARD_STATS_RACE(card_stats[LOCATION_CARD(location).card]) == TYPE_TRAP)

/* takes the negating Traps that `condition` picks off the list: they are negated themselves */
#define REMOVE_TRAPS(condition)                                      \
    {                                                                \
        i = 0;                                                       \
        while (i < count) {                                          \
            if (IS_TRAP(cards[i]) && condition) {                    \
                for (k = i; k < count; k++) cards[k] = cards[k + 1]; \
                count--;                                             \
            } else i++;                                              \
        }                                                            \
    }

/* negates the cards that Jinzo, Royal Decree, Imperial Order, Spell Canceller and card 5269 on the field
   negate, and gives the others their effect back; tells whether anything changed */
s32 UpdateNegatedCards(void) {
    u8 cards[24];
    u16 changes[24];
    u16 occupied[2];
    s32 count = 0;
    s32 swapped;
    Negates16 negates = 0;
    s32 change_count = 0;
    s32 has_jinzo = 0;
    s32 has_decree = 0;
    s32 decree = -1;
    s32 i, k;

    if (SysState.duel_linked && DUEL_FIELD->select.turn_player) return 0;
    if (EffectContext.resolve_step != RESOLVE_NONE && EffectContext.resolve_step < RESOLVE_LINK_DONE)
        return 0;
    for (i = 0; i < 2; i++)
        for (k = 0; k < ZONE_FIELD; k++) {
            u32 location = DUEL_FIELD->select.field[i][k];

            if (IS_FACE_UP_CARD(location)) switch (card_number_to_id[LOCATION_CARD(location).card]) {
                    case CARD_JINZO:
                        if (PLACE_ZONE(LOCATION_CARD(location).zone) == ZONE_MONSTER) {
                            has_jinzo = 1;
                            ADD_NEGATING_CARD(location)
                        }
                        break;
                    case CARD_ROYAL_DECREE:
                        if (TestCardFlagAt(location, CARD_FLAG_ACTIVATED)) {
                            if (!has_decree) {
                                decree = location;
                                has_decree = 1;
                            } else if (ACTIVATED_ORDER(location) > ACTIVATED_ORDER(decree)) decree = location;
                            ADD_NEGATING_CARD(location)
                        }
                        break;
                    case CARD_IMPERIAL_ORDER:
                    case CARD_ORD_5269:
                        if (TestCardFlagAt(location, CARD_FLAG_ACTIVATED)) {
                            ADD_NEGATING_CARD(location)
                        }
                        break;
                    case CARD_SPELL_CANCELLER:
                        if (PLACE_ZONE(LOCATION_CARD(location).zone) == ZONE_MONSTER) {
                            ADD_NEGATING_CARD(location)
                        }
                        break;
                }
        }
    do {
        s32 last = count - 1;

        swapped = 0;
        for (i = 0; i < last; i++)
            if (ACTIVATED_ORDER(cards[i]) > ACTIVATED_ORDER(cards[i + 1])) {
                u8 card = cards[i];

                cards[i] = cards[i + 1];
                cards[i + 1] = card;
                swapped = 1;
            }
    } while (swapped);
    if (has_jinzo) REMOVE_TRAPS(1)
    else if (has_decree) REMOVE_TRAPS(decree != cards[i])
    for (i = 0; i < count; i++) switch (card_number_to_id[LOCATION_CARD(cards[i]).card]) {
            case CARD_JINZO:
            case CARD_ROYAL_DECREE:
                negates |= NEGATES_TRAPS;
                break;
            case CARD_IMPERIAL_ORDER:
            case CARD_SPELL_CANCELLER:
                negates |= NEGATES_SPELLS;
                break;
            case CARD_ORD_5269:
                negates |= NEGATES_EQUIPS;
                break;
        }
    for (i = 0; i < 2; i++)
        for (k = 0; k <= ZONE_FIELD; k++) {
            u32 location = DUEL_FIELD->select.field[i][k];

            if (IS_FACE_UP_CARD(location)) {
                s32 negated = TestCardFlagAt(location, CARD_FLAG_NEGATED);
                s32 is_negating = 0;
                s32 negate, restored, n;

                for (n = 0; n < count && !is_negating; n++)
                    if (cards[n] == location) is_negating = 1;
                switch (CARD_STATS_RACE(card_stats[LOCATION_CARD(location).card])) {
                    case TYPE_TRAP:
                        restored = 0;
                        if (negates & NEGATES_TRAPS) {
                            if (!negated && !is_negating) ADD_CHANGE(location, 1)
                        } else if (negated) {
                            ADD_CHANGE(location, 0)
                            restored = 1;
                        }
                        if (has_decree && !has_jinzo && location == decree && negated && !restored)
                            ADD_CHANGE(location, 0)
                        break;
                    case TYPE_SPELL:
                        negate = negates & NEGATES_SPELLS;
                        if (negates & NEGATES_EQUIPS) {
                            if (CARD_STATS_SUBTYPE(card_stats[LOCATION_CARD(location).card]) == SUBTYPE_EQUIP)
                                negate = 1;
                            switch (LOCATION_CARD(location).link_kind) {
                                case CARD_LINK_EQUIP:
                                case CARD_LINK_UNION:
                                    negate = 1;
                            }
                        }
                        NEGATE_OR_RESTORE(location)
                        break;
                    default:
                        negate = 0;
                        if (negates & NEGATES_EQUIPS) switch (LOCATION_CARD(location).link_kind) {
                                case CARD_LINK_EQUIP:
                                case CARD_LINK_UNION:
                                    negate = 1;
                            }
                        NEGATE_OR_RESTORE(location)
                        break;
                }
            }
        }
    for (i = 0; i < 2; i++) {
        occupied[i] = 0;
        for (k = 0; k < ZONE_FIELD; k++)
            if (DUEL_FIELD->select.field[i][k] != LOCATION_NONE) occupied[i] |= MASK_BIT(k);
    }
    CleanupCardActions();
    for (i = 0; i < change_count; i++) {
        s32 location = LOW_BYTE(changes[i]);
        s32 negated = HIGH_BYTE(changes[i]);

        QueueActionParam(ACTION_REFRESH_SELECTED_CARD, location);
        QueueActionParams(ACTION_SET_CARD_NEGATED, location, negated);
        ChangeNegatedCardEffect(location, negated, occupied);
    }
    ProcessCardActions();
    if (change_count > 0) {
        DUEL_FIELD->select.unused_18_1 = 1;
        DUEL_FIELD->select.stats_refresh_pending = 1;
        return 1;
    }
    return 0;
}
