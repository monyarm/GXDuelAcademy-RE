#include "global.h"
#include "game/duel.h"
#include "game/sort.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

void SwapEffectPlayers(struct CardEffectArgs *args);
void QueueDuelCommand(u16 command, const void *data, u32 size);
void QueueShowSummonFromHand(u32 player, u32 location);

/* queues the effect of the card at a location for an event; `trigger` packs its player (bit 31), the event (bits
   25-30), the trigger variant (21-24) and the location, `cards` the event's two cards. In a link duel the other
   side is told instead when it is not this one's turn */
void TriggerCardEffectEventAtLocation(u32 trigger, u32 cards) {
    struct CardEffectArgs args;
    u16 data[4];
    s32 busy;

    args.player = trigger >> 31;
    args.location = trigger & 0xFF;
    args.event = (trigger & 0x7E000000) >> 25;
    args.sub_event = (trigger & 0x1E00000) >> 21;
    args.negated = 0;
    args.unk_2_4 = 0;
    args.event_value = cards;
    args.event_value_2 = cards >> 16;
    if (SysState.duel_linked && DUEL_FIELD->select.turn_player) {
        SwapEffectPlayers(&args);
        trigger = args.player << 31 | (u8)(args.event & 0x3F) << 25 | args.sub_event << 21 | args.location;
        cards = args.event_value | args.event_value_2 << 16;
        data[0] = trigger;
        data[1] = trigger >> 16;
        data[2] = cards;
        data[3] = cards >> 16;
        QueueDuelCommand(0xF053, data, sizeof(data));
        return;
    }
    QueueShowSummonFromHand(args.player, args.location);
    busy = 1;
    if (EffectContext.chain_step != 0) {
        u8 waiting = EffectContext.unk_7BC_26;

        busy = waiting != 0;
    }
    if (busy) {
        LoadDataInWordChuncks(&EffectContext.pending[EffectContext.pending_count], &args, sizeof(args));
        EffectContext.pending_count++;
    } else {
        if (EffectContext.pending_step <= 5u)
            LoadDataInWordChuncks(&EffectContext.respond_to, &args, sizeof(args));
        EffectContext.unk_7BC_26 = 1;
    }
}
