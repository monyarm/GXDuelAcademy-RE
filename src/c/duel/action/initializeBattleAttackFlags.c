#include "global.h"
#include "game/action.h"
#include "card_ids.h"
#include "game/card.h"
#include "structs/DuelField.h"

void InitializeBattleAttackFlags(void) {
    u32 player = ACTION_PLAYER();
    s32 zone;
    for (zone = 0; zone <= 4; zone++) {
        u8 location = DUEL_FIELD->select.field[player][zone];
        if (location != LOCATION_NONE) {
            if (TestCardFlagAt(location, CARD_FLAG_UNK_11)) {
                ClearCardFlagAt(location, CARD_FLAG_UNK_11);
                SetCardFlagAt(location, CARD_FLAG_UNK_11);
            }
            ClearCardFlagAt(location, CARD_FLAG_UNK_22);
            switch (card_number_to_id[LOCATION_U8_CARD(location).card]) {
                case CARD_HAYABUSA_KNIGHT:
                case CARD_MATAZA_THE_ZAPPER:
                case CARD_MERMAID_KNIGHT:
                case CARD_MASTER_MONK:
                case CARD_CYBER_TWIN_DRAGON:
                    SetCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT); /* they attack twice */
                    break;
            }
        }
    }
    ActionQueue.running = 0;
}
