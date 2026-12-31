#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

u16 TestCardFlagAt(u32 location, enum CardFlag flag);
void QueueActionParams(enum Action action, u32 a, u32 b);
void ChangeNegatedCardEffect(u32 location, u32 negated, u16 *occupied);
s32 UpdateNegatedCards(void);
s32 IsUnionMonster(u16 card);

#define IS_CARD_TYPE(location, type) (CARD_STATS_RACE(card_stats[LOCATION_CARD(location).card]) == type)

#define IS_LINKED_TO_MONSTER(location, kind)                                                \
    (PLACE_ZONE(LOCATION_CARD(LOCATION_CARD(location).link_target).zone) == ZONE_MONSTER && \
     LOCATION_CARD(location).link_kind == kind)

/* the monsters that lie in the Spell & Trap Zone as Equip Spells */
#define NEGATE_EQUIPPED_MONSTERS(location)                                                               \
    switch (card_number_to_id[LOCATION_CARD(location).card]) {                                           \
        case CARD_BLAST_SPHERE:                                                                          \
        case CARD_KISEITAI:                                                                              \
            if (LOCATION_CARD(location).link_target != LOCATION_NONE &&                                  \
                IS_LINKED_TO_MONSTER(location, CARD_LINK_EQUIP))                                         \
                negate = 1;                                                                              \
    }                                                                                                    \
    if (IsUnionMonster(LOCATION_CARD(location).card) && IS_LINKED_TO_MONSTER(location, CARD_LINK_UNION)) \
        negate = 1;

/* Jinzo, Royal Decree (Traps), Imperial Order, Spell Canceller (Spells), card 5269 (Equip Spells):
   negates the face-up cards of that kind in the Spell & Trap and Field Zones */
enum EffectHandlerStep EffectLockCardType(struct CardEffectArgs *args)
{
    u16 occupied[2];
    s32 player, i;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    for (player = 0; player < 2; player++) {
        occupied[player] = 0;
        for (i = 0; i < ZONE_FIELD; i++)
            if (DUEL_FIELD->select.field[player][i] != LOCATION_NONE) occupied[player] |= MASK_BIT(i);
    }
    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START:
            QueueActionParams(PLAYER_ACTION(args->player, ACTION_SET_CARD_FLAG), args->location,
                              CARD_FLAG_ACTIVATED);
            return EFFECT_HANDLER_STEP_127;
        case EFFECT_HANDLER_STEP_127:
            for (player = 0; player < 2; player++)
                for (i = ZONE_SPELL_TRAP; i <= ZONE_FIELD; i++) {
                    s32 location = DUEL_FIELD->select.field[player][i];

                    if (location != LOCATION_NONE && !IS_TOKEN_SLOT_U32(LOCATION_SLOT(location)) &&
                        location != args->location && LOCATION_CARD(location).face_up) {
                        s32 negate = 0;

                        switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                            case CARD_JINZO:
                            case CARD_ROYAL_DECREE:
                                if (IS_CARD_TYPE(location, TYPE_TRAP)) negate = 1;
                                break;
                            case CARD_IMPERIAL_ORDER:
                            case CARD_SPELL_CANCELLER:
                                if (IS_CARD_TYPE(location, TYPE_SPELL)) negate = 1;
                                NEGATE_EQUIPPED_MONSTERS(location)
                                break;
                            case CARD_ORD_5269:
                                if (IS_CARD_TYPE(location, TYPE_SPELL) &&
                                    CARD_STATS_SUBTYPE(card_stats[LOCATION_CARD(location).card]) ==
                                        SUBTYPE_EQUIP)
                                    negate = 1;
                                NEGATE_EQUIPPED_MONSTERS(location)
                                break;
                        }
                        if (negate && !TestCardFlagAt(location, CARD_FLAG_NEGATED)) {
                            QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_SELECTED_CARD),
                                             (u8)location);
                            QueueActionParams(PLAYER_ACTION(args->player, ACTION_SET_CARD_FLAG), (u8)location,
                                              CARD_FLAG_NEGATED);
                            if (TestCardFlagAt(location, CARD_FLAG_ACTIVATED))
                                ChangeNegatedCardEffect(location, 1, occupied);
                        }
                    }
                }
            return EFFECT_HANDLER_STEP_10;
    }
    UpdateNegatedCards();
    return EFFECT_HANDLER_STEP_DONE;
}
