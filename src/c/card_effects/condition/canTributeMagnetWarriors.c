#include "global.h"
#include "card_ids.h"
#include "card_predicates/magnet_warrior_cases.inc"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

/* All three Magnet Warriors usable as tributes for Valkyrion, from the field and then the hand */
s32 CanTributeMagnetWarriors(s32 player, s32 source) {
    u16 found = 0;
    s32 i;
    s32 has_space = 1; /* always set, so the free-slot count below never runs; the original keeps the test */
    for (i = 0; i <= 4; i++) {
        u8 location = DUEL_FIELD->select.field[player][i];
        if (location != LOCATION_NONE) {
            u32 slot = LOCATION_SLOT(location);
            if (!IS_TOKEN_SLOT(slot) && (u16)CanTributeCard(location, 2, (u16)source)) {
                switch (card_number_to_id[LOCATION_U8_CARD(location).card]) {
                    MAGNET_WARRIOR_MARK_CASES(found)
                }
            }
        }
    }
    if (found == MAGNET_WARRIOR_ALL) return 1;
    for (i = 0; i < Duelist[player].hand_count; i++) {
        switch (card_number_to_id[LOCATION_CARD(Duelist[player].hand[i]).card]) {
            MAGNET_WARRIOR_MARK_CASES(found)
        }
    }
    if (found != MAGNET_WARRIOR_ALL) return 0;
    if (has_space) return has_space;
    if (CountEmptyFieldSlots(player) > 0) return 1;
    return 0;
}
