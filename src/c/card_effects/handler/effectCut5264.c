#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

// used only by cut card 5264 (Skull Lair); names from the Konami card id (YGOPRODeck)

void GetCurrentLevel(s32 player, s32 slot);

enum EffectHandlerStep EffectCut5264(struct CardEffectArgs *args)
{
    if (!args->negated && args->target_count == 2) {
        u8 target = args->targets[0]; /* a location, taken for a slot << 8 | player: the slot is always 0 */
        u8 player = LOW_BYTE(target);
        u8 slot = HIGH_BYTE(target);
        u16 card = GetMonsterCardNumber(player, slot);

        if (IsMonsterFaceUp(player, slot) && card) GetCurrentLevel(player, slot);
    }
    return EFFECT_HANDLER_STEP_DONE;
}
