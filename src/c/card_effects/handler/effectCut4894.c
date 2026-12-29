#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

// used only by cut card 4894 (Curse of Fiend); names from the Konami card id (YGOPRODeck)

enum EffectHandlerStep EffectCut4894(struct CardEffectArgs *args, s32 target, s32 unused1, s32 unused2)
{
    s32 player;
    s32 slot;
    enum Action action;
    if (!args->negated) {
        player = 0;
        do {
            slot = 0;
            do {
                if (GetMonsterCardNumber(player, slot) != 0) {
                    if (IsMonsterFaceUp(player, slot) != 0) {
                        ChangeBattlePosition(player, slot, 0, 0);
                    } else {
                        ChangeBattlePosition(player, slot, 1, 1);
                    }
                }
                slot = slot + 1;
            } while (slot <= 4);
            player = player + 1;
        } while (player <= 1);
        if (args->player) {
            action = ACTION_PLAYER_1 | ACTION_FORBID_POSITION_CHANGES;
        } else {
            action = ACTION_FORBID_POSITION_CHANGES;
        }
        QueueActionParams(action, 1, 0);
    }
    return EFFECT_HANDLER_STEP_DONE;
}
