#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/ActionQueue.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

u16 CanEquipUnionMonster(u32 player, u32 location, u32 target);
s32 GetCardLocationAtSlot(u32 player, enum Zone zone, u32 index);
s32 CountCardInEffect(u32 player, enum CardId card, s32 exclude);
s32 FindEmptySpellTrapZone(u32 player);
void ActionMoveCard(u32 location, u32 place);
void CleanupCardLinks(u32 location);
void QueueHighlightCard(u32 player, u32 location);
void RecordSpecialSummon(u32 player, u32 location, u32 defense, u32 face_up, enum SummonFlags flags);

/* a Union Monster equips itself to its partner, or comes back as a monster */
enum EffectHandlerStep EffectUnion(struct CardEffectArgs *args)
{
    s32 i, count;

    switch (args->origin) {
        case ORIGIN_MONSTER:
            switch (EffectContext.handler_step) {
                case EFFECT_HANDLER_STEP_START:
                    if (args->target_count == 0) return EFFECT_HANDLER_STEP_DONE;
                    if (!CanEquipUnionMonster(args->player, args->location, args->targets[0]))
                        return EFFECT_HANDLER_STEP_DONE;
                    QueueActionParams(PLAYER_ACTION(args->player, ACTION_CLEAR_CARD_FLAG), args->location,
                                      CARD_FLAG_ONCE_PER_TURN_EFFECT_2);
                    ActionMoveCard(args->location, CARD_PLACE(args->player, ZONE_SPELL_TRAP,
                                                              FindEmptySpellTrapZone(args->player), 1, 0));
                    CleanupCardLinks(args->location);
                    return EFFECT_HANDLER_STEP_127;
                case EFFECT_HANDLER_STEP_127:
                    QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_CARD_STATS), args->location);
                    QueueActionParams3(PLAYER_ACTION(args->player, ACTION_LINK_EQUIP_CARD), args->location,
                                       args->targets[0], CARD_LINK_EQUIP);
                    QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_CARD_STATS),
                                     args->targets[0]);
                    return EFFECT_HANDLER_STEP_126;
                case EFFECT_HANDLER_STEP_126:
                    /* each Morale Boost gives LP when a monster gets an Equip Card */
                    count = CountCardInEffect(0, CARD_MORALE_BOOST, LOCATION_NONE) +
                            CountCardInEffect(1, CARD_MORALE_BOOST, LOCATION_NONE);
                    if (count > 0) {
                        for (i = 0; i < 5; i++) {
                            s32 location = GetCardLocationAtSlot(args->player, ZONE_SPELL_TRAP, i);

                            if (location != LOCATION_NONE &&
                                card_number_to_id[LOCATION_CARD(location).card] == CARD_MORALE_BOOST) {
                                QueueHighlightCard(args->player, location);
                                break;
                            }
                        }
                        GainLifePoints(LOCATION_PLAYER(LOCATION_CARD(args->location).zone), count * 1000);
                    }
                    return EFFECT_HANDLER_STEP_DONE;
            }
            break;
        case ORIGIN_FACE_UP:
            if (!args->negated) {
                switch (EffectContext.handler_step) {
                    case EFFECT_HANDLER_STEP_START:
                        QueueActionParam(PLAYER_ACTION(args->player, ACTION_UNLINK_CARD), args->location);
                        return EFFECT_HANDLER_STEP_127;
                    case EFFECT_HANDLER_STEP_127:
                        RecordSpecialSummon(args->player, args->location, 0, 1, 0);
                        return EFFECT_HANDLER_STEP_126;
                    case EFFECT_HANDLER_STEP_126:
                        QueueActionParams(PLAYER_ACTION(args->player, ACTION_CLEAR_CARD_FLAG), args->location,
                                          CARD_FLAG_ONCE_PER_TURN_EFFECT_2);
                        return EFFECT_HANDLER_STEP_DONE;
                }
            }
            break;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
