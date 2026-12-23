#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/DuelField.h"

u16 TestCardFlagAt(u32 location, u32 flag);
void TriggerCardEffectEventAtLocation(u32, u32);

/* sets off the effect of a Fusion Gate in a player's Field Zone */
void F_080785C0(void) {
    s32 player;

    for (player = 0; player < 2; player++) {
        u32 location = DUEL_FIELD->select.field[player][10];
        if (location == LOCATION_NONE) continue;
        if (LOCATION_SLOT(location) - 100 <= 26u) continue; /* a Token */
        if (TestCardFlagAt(location, CARD_FLAG_UNK_31)) continue;
        if (card_number_to_id[LOCATION_CARD(location).card] == CARD_FUSION_GATE) {
            TriggerCardEffectEventAtLocation(location | 0xC00000, 0);
            DUEL_FIELD->select.unk_59_0 = 0;
            return;
        }
    }
    DUEL_FIELD->select.unk_59_0 = 0;
}
