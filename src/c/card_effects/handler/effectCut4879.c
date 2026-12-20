#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

// used only by cut card 4879 (The Stern Mystic); names from the Konami card id (YGOPRODeck)

s32 EffectCut4879(struct CardEffectArgs *args, s32 a1, s32 a2, s32 a3) {
    s32 v0;
    s32 v1;
    s32 v2;
    s32 v3;
    s32 v4;
    s32 action;
    s32 v6;
    if (!CARD_EFFECT_ARGS_NEGATED(args)) {
        v1 = 0;
        do {
            if (v1 != 0) {
                v3 = args->player;
            } else {
                v3 = OPPONENT(args->player);
            }
            v2 = 0;
            do {
                if (GetMonsterCardNumber(v3, v2) != 0) {
                    if (IsMonsterFaceUp(v3, v2) == 0) {
                        if (args->player != 0) {
                            v4 = ACTION_PLAYER_1 | ACTION_REFRESH_SELECTED_CARD;
                        } else {
                            v4 = ACTION_REFRESH_SELECTED_CARD;
                        }
                        QueueActionParams(v4, (u16)v3, (u32)(v2 << 24) >> 16);
                        if (v3 != 0) {
                            action = ACTION_PLAYER_1 | ACTION_UNK_58;
                        } else {
                            action = ACTION_UNK_58;
                        }
                        QueueActionParams(action, (u16)v2, 0);
                        v0 = *(u8 *)args;
                        F_0801AA64((u32)(v0 << 31) >> 31, GetCardLocationAtSlot(v3, 0, v2));
                        if (v3 != 0) {
                            v6 = ACTION_PLAYER_1 | ACTION_UNK_58;
                        } else {
                            v6 = ACTION_UNK_58;
                        }
                        QueueActionParams(v6, (u16)v2, 0);
                    }
                }
                v2 = v2 + 1;
            } while (v2 <= 10);
            v1 = v1 + 1;
        } while (v1 <= 1);
    }
    return 0;
}
