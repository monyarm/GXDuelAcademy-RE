#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"

s32 IsOncePerTurnEffectMonster(s32);
void QueueActionParams(enum Action action, u32 a, u32 b);

/* 0 if the monster has none */
s32 UseOncePerTurnEffect(s32 location) {
    if (IsOncePerTurnEffectMonster(location)) {
        QueueActionParams(
            PLAYER_ACTION(LOCATION_CARD(location).zone & LOCATION_PLAYER_BIT, ACTION_SET_CARD_FLAG),
            (u16)location, CARD_FLAG_ONCE_PER_TURN_EFFECT);
        if (!(IS_TOKEN_SLOT_U32(LOCATION_SLOT(location))))
            switch (card_number_to_id[LOCATION_CARD(location).card]) {
                case CARD_BAZOO_THE_SOUL_EATER:
                    QueueActionParams(PLAYER_ACTION(LOCATION_CARD(location).zone & LOCATION_PLAYER_BIT,
                                                    ACTION_END_LINKS_OF_KIND),
                                      (u16)location, CARD_LINK_UNTIL_NEXT_TURN_ENDS);
                    QueueActionParam(PLAYER_ACTION(LOCATION_CARD(location).zone & LOCATION_PLAYER_BIT,
                                                   ACTION_REFRESH_CARD_STATS),
                                     (u16)location);
            }
        return 1;
    }
    return 0;
}
