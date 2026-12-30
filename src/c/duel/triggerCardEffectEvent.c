#include "global.h"
#include "game/link_duel.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelEngine.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

s32 AreEventsBlocked(u16 condition);
void FastClearMemory(void *dst, u32 size);
void QueueDuelCommand(u16 command, const void *data, u32 size);
void SetPendingCardEffectArgs(const struct CardEffectArgs *first, const struct CardEffectArgs *second);

void TriggerCardEffectEvent(u32 player, u16 event, u32 value) {
    struct CardEffectArgs args;
    u16 data[4];

    if (EffectContext.activation_step != ACTIVATION_NONE) return;
    if (EffectContext.respond_step != 0 && EffectContext.respond_step < RESPONSE_AFTER_SUMMON) return;
    if ((u16)AreEventsBlocked(1)) return;
    if (SysState.duel_linked && DUEL_FIELD->select.turn_player) {
        data[0] = player;
        data[1] = event;
        data[2] = LOW_HALF(value);
        data[3] = HIGH_HALF(value);
        if (DuelEngine.cost_asked) return;
        if (DuelEngine.select_target_asked) return;
        if (DuelEngine.chain_response_asked) return;
        QueueDuelCommand(DUEL_COMMAND_EFFECT_EVENT, data, 10); /* the original sends 2 bytes too many */
    } else {
        FastClearMemory(&args, sizeof(args));
        args.player = player;
        args.event = event;
        args.location = LOCATION_NONE;
        args.origin = 0;
        args.event_value = LOW_HALF(value);
        args.event_value_2 = HIGH_HALF(value);
        SetPendingCardEffectArgs(&args, NULL);
        EffectContext.respond_step = RESPONSE_AFTER_SUMMON;
    }
}
