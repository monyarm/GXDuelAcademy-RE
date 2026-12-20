#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

// used only by cut card 4894 (Curse of Fiend); names from the Konami card id (YGOPRODeck)

s32 EffectCut4894(struct CardEffectArgs *args, s32 a1, s32 a2, s32 a3) {
    s32 v0;
    s32 v1;
    s32 action;
    if (!CARD_EFFECT_ARGS_NEGATED(args)) {
        v0 = 0;
        do {
            v1 = 0;
            do {
                if (GetMonsterCardNumber(v0, v1) != 0) {
                    if (IsMonsterFaceUp(v0, v1) != 0) {
                        ChangeBattlePosition(v0, v1, 0, 0);
                    } else {
                        ChangeBattlePosition(v0, v1, 1, 1);
                    }
                }
                v1 = v1 + 1;
            } while (v1 <= 4);
            v0 = v0 + 1;
        } while (v0 <= 1);
        if (args->player != 0) {
            action = ACTION_PLAYER_1 | ACTION_UNK_50;
        } else {
            action = ACTION_UNK_50;
        }
        QueueActionParams(action, 1, 0);
    }
    return 0;
}
