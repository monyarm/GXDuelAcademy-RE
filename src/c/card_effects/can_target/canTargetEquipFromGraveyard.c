#include "global.h"
#include "structs/CardEffectArgs.h"

// name: low confidence, shared by Horn of Light; Horn of the Unicorn; Malevolent Nuzzler; Sword of Deep-Seated

s32 CanTargetEquipFromGraveyard(struct CardEffectArgs *args, u16 target) {
    s32 result;
    if (!(args->origin == ORIGIN_GRAVEYARD && args->event == CARD_EFFECT_EVENT_SENT_TO_GRAVEYARD)) {
        result = (u16)CanTargetEquip(args, target, args, target);
    } else {
        result = 1;
    }
    return result;
}
