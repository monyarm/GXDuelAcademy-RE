#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "structs/EffectContext.h"

void SendCardToGraveyard(u32 location, enum CardDestination reason, u32 source);
void CleanupCardActions(void);
void ProcessCardActions(void);
void QueueUseOncePerTurnEffect(u32 location);
void ActionMoveCard(u32 location, u32 settings);
s32 FindEmptySpellTrapZone(u32 player);

/* Relinquished and Thousand-Eyes Restrict: takes a monster of the opponent as an Equip Card; it is destroyed if this
   card is no longer face-up on the field */
enum EffectHandlerStep EffectAbsorbMonster(struct CardEffectArgs *args)
{
    enum Zone to_zone = ZONE_SPELL_TRAP << 10;
    s32 index = FindEmptySpellTrapZone(args->player);

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    QueueUseOncePerTurnEffect(args->location);
    if (!CanTargetOpponentMonster(args, args->targets[0])) return EFFECT_HANDLER_STEP_DONE;
    if (index == -1) return EFFECT_HANDLER_STEP_DONE;
    if (!LOCATION_CARD(args->location).face_up) {
        CleanupCardActions();
        SendCardToGraveyard(args->targets[0],
                            CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD,
                            args->location);
        ProcessCardActions();
        return EFFECT_HANDLER_STEP_DONE;
    }
    if (LOCATION_SLOT(LOCATION_CARD(args->location).zone) != ZONE_MONSTER) {
        CleanupCardActions();
        SendCardToGraveyard(args->targets[0],
                            CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD,
                            args->location);
        ProcessCardActions();
        return EFFECT_HANDLER_STEP_DONE;
    }
    CleanupCardActions();
    SendCardToGraveyard(args->targets[0], 0, args->location);
    ProcessCardActions();
    ActionMoveCard(args->targets[0], CARD_MOVE_BY(args->player) | ((index & 0x3F) << 4 | to_zone) |
                                         (LOCATION_CARD(args->targets[0]).face_up & 1) << 3);
    QueueLinkCardOrZone(args->player, args->targets[0], args->location, CARD_LINK_ABSORBED);
    QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_SELECTED_CARD), args->targets[0]);
    QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_SELECTED_CARD), args->location);
    return EFFECT_HANDLER_STEP_DONE;
}
