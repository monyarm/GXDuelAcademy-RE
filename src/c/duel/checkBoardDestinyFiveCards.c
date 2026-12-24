#include "global.h"
#include "structs/TextState.h"
#include "structs/DuelField.h"
#include "game/duel.h"
#include "card_ids.h"
extern const u16 card_number_to_id[];

/* whether a player has Destiny Board and all four Spirit Messages in the Spell & Trap Zones */
s32 CheckBoardDestinyFiveCards(s32 player) {
    s32 found = 0;
    s32 i;

    for (i = ZONE_SPELL_TRAP; i <= ZONE_SPELL_TRAP + 4; i++) {
        u8 location = DUEL_FIELD->select.field[player][i];

        if (location == LOCATION_NONE) continue;
        if (IS_TOKEN_SLOT_U32(LOCATION_SLOT(location))) continue; /* a Token */
        switch (card_number_to_id[LOCATION_U8_CARD(location).card]) {
            case CARD_DESTINY_BOARD:
                found |= MASK_BIT(0);
                break;
            case CARD_SPIRIT_MESSAGE_I:
                found |= MASK_BIT(1);
                break;
            case CARD_SPIRIT_MESSAGE_N:
                found |= MASK_BIT(2);
                break;
            case CARD_SPIRIT_MESSAGE_A:
                found |= MASK_BIT(3);
                break;
            case CARD_SPIRIT_MESSAGE_L:
                found |= MASK_BIT(4);
                break;
        }
    }
    if (found == 31) return 1;
    return 0;
}
