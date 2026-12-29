#include "global.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectCut5011(struct CardEffectArgs *args, s32 target, s32 unused1, s32 unused2)
{

    s32 slot;
    enum Action action;
    enum Action state_action;
    s32 state_action2;
    if (!args->negated) {
        slot = 0;

        do {
            if (GetMonsterCardNumber(OPPONENT(args->player), slot) != 0) {
                if (IsMonsterFaceUp(OPPONENT(args->player), slot) == 0) {
                    if (args->player) {
                        action = ACTION_PLAYER_1 | ACTION_REFRESH_SELECTED_CARD;
                    } else {
                        action = ACTION_REFRESH_SELECTED_CARD;
                    }
                    QueueActionParams(action, (u16)OPPONENT(args->player), (u8)slot << 8);
                    if (!args->player) {
                        state_action = ACTION_PLAYER_1 | ACTION_FLIP_CARD;
                    } else {
                        state_action = ACTION_FLIP_CARD;
                    }
                    QueueActionParams(state_action, (u16)slot, 0);
                    QueueShowHandCard(args->player, GetCardLocationAtSlot(OPPONENT(args->player), 0, slot));
                    if (!args->player) {
                        state_action2 = ACTION_PLAYER_1 | ACTION_FLIP_CARD;
                    } else {
                        state_action2 = ACTION_FLIP_CARD;
                    }
                    QueueActionParams(state_action2, (u16)slot, 0);
                }
            }
            slot = slot + 1;
        } while (slot <= 10);
    }
    return EFFECT_HANDLER_STEP_DONE;
}
