#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionHiddenSoldier(struct CardEffectArgs *args, s32 a1) {
    switch ((s32)((u32)(*(u32 *)args << 13) >> 26)) {
        case CARD_EFFECT_EVENT_SUMMONED:
        case CARD_EFFECT_EVENT_FLIP_SUMMONED:
            if (args->unk_4 != LOCATION_NONE &&
                !(LOCATION_SLOT(args->unk_4) >= 100 && LOCATION_SLOT(args->unk_4) <= 126) &&
                LOCATION_PLAYER(LOCATION_CARD(args->unk_4).zone) != args->player &&
                LOCATION_CARD(args->unk_4).face_up)
                return (u16)ConditionGraveyardHasMonster(args, a1);
    }
    return 0;
}
