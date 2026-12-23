#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"

void QueueActionParams(u32 action, u32 a, u32 b);

/* frees the zones Ground Collapse or Ojama King blocks */
void F_080197A8(s32 location) {
    s32 i;

    switch (card_number_to_id[LOCATION_CARD(location).card]) {
        case CARD_GROUND_COLLAPSE:
        case CARD_OJAMA_KING:
            for (i = 0; i < LOCATION_CARD(location).linked_by_count; i++) {
                u32 kind = LOCATION_CARD(location).linked_by[i] >> 8;
                u32 zone = (u8)LOCATION_CARD(location).linked_by[i];
                if (kind == 3)
                    QueueActionParams(
                        PLAYER_ACTION(LOCATION_CARD(location).zone & 128, ACTION_BLOCK_MONSTER_ZONE), zone,
                        0);
            }
    }
}
