#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

enum
{
    HAS_WIND = 1,
    HAS_WATER = 2,
    HAS_FIRE = 4,
    HAS_EARTH = 8,
    HAS_ALL = 15
};

s32 ConditionFuhRinKaZan(struct CardEffectArgs *args, u32 target) {
    s32 attributes = 0;
    s32 player, i;
    for (player = 0; player < 2; player++) {
        for (i = 0; i < 5; i++) {
            u32 location = DUEL_FIELD->select.field[player][i];
            if (location == LOCATION_NONE) continue;
            if (!LOCATION_U8_CARD(location).face_up) continue;
            if ((u16)CardHasAttribute(location, ATTR_WIND)) attributes |= HAS_WIND;
            if ((u16)CardHasAttribute(location, ATTR_WATER)) attributes |= HAS_WATER;
            if ((u16)CardHasAttribute(location, ATTR_FIRE)) attributes |= HAS_FIRE;
            if ((u16)CardHasAttribute(location, ATTR_EARTH)) attributes |= HAS_EARTH;
        }
    }
    if (attributes != HAS_ALL || !(u16)FuhRinKaZanEffects(args, target)) return 0;
    return 1;
}
