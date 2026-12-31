#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"

s32 FindFreeMonsterZone(u32 player, u32 skip);
void ActionMoveCard(u32 location, u32 place);
void InflictDamage(s32 player, s32 amount);
void QueueActionParams(u32 action, u32 a, u32 b);
void QueueShowSummonFromHand(u32 player, u32 location);
u16 TestCardFlag(u32 player, u32 slot, u32 flag);

/* a monster goes over to the other player's field; returns the bit of its new zone, 0 if it cannot */
s32 SwitchControl(u16 location, u32 skip) {
    s32 player = LOCATION_PLAYER(LOCATION_CARD(location).zone);
    s32 zone = PLACE_ZONE(LOCATION_CARD(location).zone);
    s32 free = FindFreeMonsterZone(1 - player, skip);

    if (location == LOCATION_NONE || zone != ZONE_MONSTER || free == -1) return 0;
    if (card_number_to_id[LOCATION_CARD(location).card] == CARD_MATAZA_THE_ZAPPER &&
        LOCATION_CARD(location).face_up) {
        QueueShowSummonFromHand(LOCATION_PLAYER(location), location);
        return 0;
    }
    ActionMoveCard(location, CARD_PLACE(1 - player, ZONE_MONSTER, free, LOCATION_CARD(location).face_up,
                                        LOCATION_CARD(location).defense_position));
    if (IS_TOKEN_SLOT(LOCATION_SLOT(location))) return MASK_BIT(free);
    switch (card_number_to_id[LOCATION_CARD(location).card]) {
        case CARD_ORD_4490:
            if (!TestCardFlag(LOCATION_PLAYER(location), LOCATION_SLOT(location),
                              CARD_FLAG_ONCE_PER_TURN_EFFECT)) {
                QueueShowSummonFromHand(LOCATION_PLAYER(location), location);
                QueueActionParams(PLAYER_ACTION(player, ACTION_CLEAR_CARD_FLAG), location,
                                  CARD_FLAG_ONCE_PER_TURN_EFFECT);
                InflictDamage(1 - player, 2000);
            }
            break;
        case CARD_ORD_4553:
            if (!TestCardFlag(LOCATION_PLAYER(location), LOCATION_SLOT(location),
                              CARD_FLAG_ONCE_PER_TURN_EFFECT)) {
                QueueShowSummonFromHand(LOCATION_PLAYER(location), location);
                QueueActionParams(PLAYER_ACTION(player, ACTION_CLEAR_CARD_FLAG), location,
                                  CARD_FLAG_ONCE_PER_TURN_EFFECT);
                InflictDamage(player, 3000);
            }
            break;
    }
    return MASK_BIT(free);
}
