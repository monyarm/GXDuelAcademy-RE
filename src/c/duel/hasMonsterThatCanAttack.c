#include "global.h"
#include "game/duel.h"
#include "structs/DuelField.h"

u16 TestCardFlagAt(u32 location, enum CardFlag flag);
s32 CanMonsterAttack(u32 location);

s32 HasMonsterThatCanAttack(s32 player) {
    s32 i;

    for (i = 0; i < 5; i++) {
        u8 location = DUEL_FIELD->select.field[player][i];

        if (location != LOCATION_NONE && !TestCardFlagAt(location, CARD_FLAG_CANNOT_ATTACK) &&
            CanMonsterAttack(location))
            return 1;
    }
    return 0;
}
