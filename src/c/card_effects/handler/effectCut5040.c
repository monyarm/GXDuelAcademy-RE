#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

// used only by cut card 5040 (Electromagnetic Bagworm); names from the Konami card id (YGOPRODeck)

u16 GetCurrentRace(s32 player, s32 slot);

static inline u32 PlayerSlot(u32 player, u8 slot) {
    return slot << 8 | player;
}

enum EffectHandlerStep EffectCut5040(struct CardEffectArgs *args)
{
    if (!args->negated && args->target_count == 1) {
        u8 target = args->targets[0]; /* a location, taken for a slot << 8 | player: the slot is always 0 */
        u8 player = LOW_BYTE(target);
        u8 slot = HIGH_BYTE(target);
        s32 zone = FindFreeMonsterZone(args->player, 0);

        if (player != args->player && GetMonsterCardNumber(player, slot) && IsMonsterFaceUp(player, slot) &&
            zone != -1 && GetCurrentRace(player, slot) == TYPE_MACHINE)
            QueueLinkCardOrZone(args->player, LOCATION_CARD(args->location).card,
                                PlayerSlot(args->player, zone), CARD_LINK_THIS_TURN);
    }
    return EFFECT_HANDLER_STEP_DONE;
}
