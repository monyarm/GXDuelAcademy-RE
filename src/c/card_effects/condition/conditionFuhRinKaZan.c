#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionFuhRinKaZan(struct CardEffectArgs *args, u32 target) {
    s32 attributes = 0;
    s32 player, i;
    for (player = 0; player < 2; player++) {
        for (i = 0; i < 5; i++) {
            u32 location = DUEL_FIELD->select.field[player][i];
            if (location == LOCATION_NONE) continue;
            if (!LOCATION_U8_CARD(location).face_up) continue;
            if ((u16)CardHasAttribute(location, 6)) attributes |= 1;
            if ((u16)CardHasAttribute(location, 3)) attributes |= 2;
            if ((u16)CardHasAttribute(location, 4)) attributes |= 4;
            if ((u16)CardHasAttribute(location, 5)) attributes |= 8;
        }
    }
    if (attributes != 15 || !(u16)FuhRinKaZanEffects(args, target)) return 0;
    return 1;
}
