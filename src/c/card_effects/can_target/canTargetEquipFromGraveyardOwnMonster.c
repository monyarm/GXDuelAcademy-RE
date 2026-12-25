#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

/* name: low confidence. Nothing calls it: CanTargetEquipFromGraveyard with the return from the graveyard
   limited to a monster of the player's own. */
s32 CanTargetEquipFromGraveyardOwnMonster(struct CardEffectArgs *args, u16 target) {
    if (args->event == CARD_EFFECT_EVENT_SENT_TO_GRAVEYARD && args->origin == ORIGIN_GRAVEYARD) {
        if (target != LOCATION_NONE && LOCATION_PLAYER(LOCATION_CARD(target).zone) == args->player)
            return (u16)CanTributeCard(target, TRIBUTE_FOR_EFFECT, args->location);
        return 0;
    }
    return (u16)CanTargetEquip(args, target);
}
