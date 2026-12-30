#include "global.h"
#include "game/link_duel.h"
#include "game/duel.h"
#include "game/sort.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

void SwapEffectPlayers(struct CardEffectArgs *args);
void QueueDuelCommand(u16 command, const void *data, u32 size);
void QueueShowSummonFromHand(u32 player, u32 location);

/* queues the effect of the card at a location for an event; `trigger` is an EFFECT_TRIGGER, `cards` the event's two cards. In
   a link duel the other side is told instead when it is not this one's turn */
void TriggerCardEffectEventAtLocation(u32 trigger, u32 cards) {
    struct CardEffectArgs args;
    u16 data[4];
    s32 busy;

    args.player = TRIGGER_PLAYER(trigger);
    args.location = TRIGGER_LOCATION(trigger);
    args.event = TRIGGER_EVENT(trigger);
    args.origin = TRIGGER_ORIGIN(trigger);
    args.negated = 0;
    args.goes_to_graveyard = 0;
    args.event_value = cards;
    args.event_value_2 = HIGH_HALF(cards);
    if (SysState.duel_linked && DUEL_FIELD->select.turn_player) {
        SwapEffectPlayers(&args);
        trigger = EFFECT_TRIGGER(args.player, args.event, args.origin, args.location);
        cards = HALVES(args.event_value, args.event_value_2);
        data[0] = trigger;
        data[1] = HIGH_HALF(trigger);
        data[2] = cards;
        data[3] = HIGH_HALF(cards);
        QueueDuelCommand(DUEL_COMMAND_RESPONSE, data, sizeof(data));
        return;
    }
    QueueShowSummonFromHand(args.player, args.location);
    busy = 1;
    if (EffectContext.chain_step != 0) {
        ActivationStep8 step = EffectContext.activation_step;

        busy = step != ACTIVATION_NONE;
    }
    if (busy) {
        LoadDataInWordChuncks(&EffectContext.pending[EffectContext.pending_count], &args, sizeof(args));
        EffectContext.pending_count++;
    } else {
        if (EffectContext.pending_step <= 5u)
            LoadDataInWordChuncks(&EffectContext.respond_to, &args, sizeof(args));
        EffectContext.activation_step = ACTIVATION_START;
    }
}
