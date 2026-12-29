#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

// used only by cut card 4991 (Earthshaker); names from the Konami card id (YGOPRODeck)

enum EffectHandlerStep EffectCut4991(struct CardEffectArgs *args)
{
    s32 side;
    s32 slot;
    s32 player;
    if (!args->negated && args->target_count == 1) {
        side = 0;
        do {
            if (side != 0) {
                player = args->player;
            } else {
                player = OPPONENT(args->player);
            }
            slot = 0;
            do {
                if (GetMonsterCardNumber(player, slot) != 0) {
                    if (IsMonsterFaceUp(player, slot) != 0) GetCurrentAttribute(player, slot);
                }
                slot = slot + 1;
            } while (slot <= 4);
            side = side + 1;
        } while (side <= 1);
    }
    return EFFECT_HANDLER_STEP_DONE;
}
