#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionInfernoTempest(struct CardEffectArgs *args) {
    if (CanBanishFromGraveyard(args->player)) {
        switch (args->event) {
            case CARD_EFFECT_EVENT_BATTLE_DAMAGE:
                if (LOCATION_PLAYER(LOCATION_CARD((u8)args->unk_6).zone) == OPPONENT(args->player) &&
                    args->unk_4 >= 3000)
                    return 1;
        }
    }
    return 0;
}
