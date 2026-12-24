#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/Duelist.h"

/* 1 if the player has monsters, all of them in defense position, and no Spell or Trap Cards */
s32 HasOnlyDefenseMonsters(u32 player) {
    s32 found = 0;
    s32 i;

    for (i = 5; i <= 10; i++) {
        if (DUEL_FIELD->select.field[player][i] != LOCATION_NONE) return 0;
    }
    for (i = 0; i <= 4; i++) {
        u8 location = DUEL_FIELD->select.field[player][i];

        if (location != LOCATION_NONE) {
            if (!LOCATION_U8_CARD(location).defense_position) return 0;
            found = 1;
        }
    }
    return found;
}
