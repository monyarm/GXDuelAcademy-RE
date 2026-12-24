#include "global.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

s32 EffectCut5011(struct CardEffectArgs *args, s32 a1, s32 a2, s32 a3) {

    s32 v2;
    s32 action;
    s32 v4;
    s32 v5;
    if (!args->negated) {
        v2 = 0;

        do {
            if (GetMonsterCardNumber(OPPONENT(args->player), v2) != 0) {
                if (IsMonsterFaceUp(OPPONENT(args->player), v2) == 0) {
                    if (args->player) {
                        action = ACTION_PLAYER_1 | ACTION_REFRESH_SELECTED_CARD;
                    } else {
                        action = ACTION_REFRESH_SELECTED_CARD;
                    }
                    QueueActionParams(action, (u16)OPPONENT(args->player), (u32)(v2 << 24) >> 16);
                    if (!args->player) {
                        v4 = ACTION_PLAYER_1 | ACTION_UNK_58;
                    } else {
                        v4 = ACTION_UNK_58;
                    }
                    QueueActionParams(v4, (u16)v2, 0);
                    QueueShowHandCard(args->player, GetCardLocationAtSlot(OPPONENT(args->player), 0, v2));
                    if (!args->player) {
                        v5 = ACTION_PLAYER_1 | ACTION_UNK_58;
                    } else {
                        v5 = ACTION_UNK_58;
                    }
                    QueueActionParams(v5, (u16)v2, 0);
                }
            }
            v2 = v2 + 1;
        } while (v2 <= 10);
    }
    return 0;
}
