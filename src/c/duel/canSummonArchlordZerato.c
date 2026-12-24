#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/DuelField.h"

u32 GetFieldSpell(void);
u16 CanTributeCard(u32 location, u32 kind, u32 except);

/* Archlord Zerato: a face-up Warrior of Zera to Tribute while The Sanctuary in the Sky is in play */
s32 CanSummonArchlordZerato(u32 player) {
    s32 i;

    if (GetFieldSpell() != CARD_THE_SANCTUARY_IN_THE_SKY) return 0;
    {
        for (i = 0; i <= 4; i++) {
            u8 location = DUEL_FIELD->select.field[player][i];

            if (location == LOCATION_NONE || IS_TOKEN_SLOT_U32(LOCATION_SLOT(location))) continue;
            switch (card_number_to_id[LOCATION_U8_CARD(location).card]) {
                case CARD_WARRIOR_OF_ZERA:
                    if (CanTributeCard(location, 1, LOCATION_NONE) && LOCATION_U8_CARD(location).face_up)
                        return 1;
            }
        }
    }
    return 0;
}
