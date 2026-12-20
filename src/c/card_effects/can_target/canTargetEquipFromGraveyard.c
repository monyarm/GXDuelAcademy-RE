#include "global.h"
#include "structs/CardEffectArgs.h"

// name: low confidence, shared by Horn of Light; Horn of the Unicorn; Malevolent Nuzzler; Sword of Deep-Seated

s32 CanTargetEquipFromGraveyard(struct CardEffectArgs *args, u16 target) {
    s32 v0;
    if (!CARD_EFFECT_ARGS_IS(args, 4, CARD_EFFECT_EVENT_GRAVEYARD)) {
        v0 = (u16)CanTargetEquip(args, target, args, target);
    } else {
        v0 = 1;
    }
    return v0;
}
