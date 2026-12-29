#include "global.h"
#include "structs/CardEffectArgs.h"
#include "game/duel.h"
#include "structs/CardEffect.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 FindCardEffect(u16 card);
void LoadDataInWordChuncks(void *dst, const void *src, u32 size);
void QueueActionParams(enum Action action, u32 a, u32 b);

/* unused: runs the handler of another card's effect in place of the card's own */
u32 RunBorrowedEffect(struct CardEffectArgs *args, struct CardEffectArgs *other) {
    if (EffectContext.handler_step == EFFECT_HANDLER_STEP_START) {
        LoadDataInWordChuncks(&EffectContext.borrowed_effect, args, sizeof(*args));
        EffectContext.borrowed_effect.location = other->location;
        EffectContext.borrowed_effect.player = other->player;
        EffectContext.borrowed_handler =
            card_effect_table[FindCardEffect(LOCATION_CARD(other->location).card)].handler;
        if (EffectContext.borrowed_handler == NULL) {
            QueueActionParams(PLAYER_ACTION(args->player, ACTION_NEGATE), 1, 0);
            return 0;
        }
    }
    EffectContext.handler_step = EffectContext.borrowed_handler(&EffectContext.borrowed_effect, NULL);
    if (EffectContext.handler_step == 0) {
        QueueActionParams(PLAYER_ACTION(args->player, ACTION_NEGATE), 1, 0);
        return 0;
    }
    return EffectContext.handler_step;
}
