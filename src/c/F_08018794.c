#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"

s32 IsOncePerTurnEffectMonster(s32);
void QueueActionParams(u32 action, u32 a, u32 b);

/* marks a monster's once per turn effect as used; 0 if it has none */
s32 F_08018794(s32 location) {
    if (IsOncePerTurnEffectMonster(location)) {
        QueueActionParams(PLAYER_ACTION(LOCATION_CARD(location).zone & 128, ACTION_SET_CARD_FLAG),
                          (u16)location, CARD_FLAG_ONCE_PER_TURN_EFFECT);
        if (!((u32)(LOCATION_SLOT(location) - 100) <= 26))
            switch (card_number_to_id[LOCATION_CARD(location).card]) {
                case CARD_BAZOO_THE_SOUL_EATER:
                    QueueActionParams(PLAYER_ACTION(LOCATION_CARD(location).zone & 128, 83), (u16)location,
                                      13);
                    QueueActionParam(
                        PLAYER_ACTION(LOCATION_CARD(location).zone & 128, ACTION_REFRESH_CARD_STATS),
                        (u16)location);
            }
        return 1;
    }
    return 0;
}
