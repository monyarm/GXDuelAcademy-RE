#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionBottomlessTrapHole(struct CardEffectArgs *args) {
    s32 location = args->unk_4;
    u32 owner = LOCATION_PLAYER(LOCATION_CARD(location).zone);
    u32 slot = LOCATION_SLOT(LOCATION_CARD(location).zone);
    s32 atk = LOCATION_CARD(location).atk;
    switch ((s32)((u32)(*(u32 *)args << 13) >> 26)) {
        case CARD_EFFECT_EVENT_SUMMONED:
        case CARD_EFFECT_EVENT_FLIP_SUMMONED:
        case CARD_EFFECT_EVENT_SPECIAL_SUMMONED:
            if (location != LOCATION_NONE && slot == ZONE_MONSTER && args->player != owner &&
                LOCATION_CARD(location).face_up && atk >= 1500)
                return 1;
    }
    return 0;
}
