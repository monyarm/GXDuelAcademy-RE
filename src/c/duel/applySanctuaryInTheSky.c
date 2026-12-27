#include "global.h"
#include "card_ids.h"
#include "structs/BattleState.h"
#include "structs/DuelField.h"
#include "game/duel.h"

u32 GetFieldSpell(void);

/* The Sanctuary in the Sky: the battles of Fairy monsters do their controllers no damage */
void ApplySanctuaryInTheSky(struct BattleState *battle) {
    s32 fairy, i, j;

    if (GetFieldSpell() != CARD_THE_SANCTUARY_IN_THE_SKY) return;
    fairy = 0;
    if (LOCATION_CARD(battle->attacker).race == TYPE_FAIRY) fairy = 1;
    if (!battle->direct_attack && LOCATION_CARD(battle->target).race == TYPE_FAIRY) fairy = 1;
    if (!fairy) return;
    for (i = 0; i <= 1; i++) {
        for (j = 0; j <= 4; j++) {
            u8 location = DUEL_FIELD->select.field[i][j];

            if (location != LOCATION_NONE && LOCATION_U8_CARD(location).race == TYPE_FAIRY &&
                LOCATION_U8_CARD(location).face_up)
                battle->sides[i].damage = 0;
        }
    }
}
