#include "global.h"
#include "audio_ids.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

/* lets the player pick a card (enum PickMask) that canTarget (if any) accepts and that is not one of
   the first `count` targets, and adds it to the targets; 1 when it did */
u32 PickEffectTarget(struct CardEffectArgs *args, u32 mask, s32 count,
                     u16 (*canTarget)(struct CardEffectArgs *, u16)) {
    u32 location;
    s32 i;
    if (!PickFieldLocation(mask)) return 0;
    location = DUEL_FIELD->select.picked_location;
    if (canTarget != NULL && !canTarget(args, location)) goto invalid;
    for (i = 0; i < count; i++) {
        if (args->targets[i] == location) goto invalid;
    }
    if (!(u16)SelectEffectTarget(args, location)) return 0;
    return 1;
invalid:
    PlaySfx(SOUND_ERROR);
    return 0;
}
