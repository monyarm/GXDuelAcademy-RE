#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/Duelist.h"
u32 CanTributeCard(u32 location, u32 a1, u32 a2);

/* 1 if the player has a Levia-Dragon - Daedalus they can tribute */
s32 F_0806E5B4(u32 player) {
    s32 i;

    for (i = 0; i <= 4; i++) {
        u32 location = DUEL_FIELD->select.field[player][i];

        if (location != LOCATION_NONE) {
            u32 slot = LOCATION_SLOT(location);

            if (!IS_TOKEN_SLOT_U32(slot)) {
                u16 id = card_number_to_id[Duelist[location >> 7].cards[slot].card];

                if (id == CARD_LEVIA_DRAGON_DAEDALUS && (u16)CanTributeCard(location, 1, LOCATION_NONE))
                    return 1;
            }
        }
    }
    return 0;
}
