#include "global.h"
#include "audio_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/DuelField.h"

s32 CountOtherTributableMonsters(u32 player, u32 except, enum TributeFor tribute_for, u16 source);
s32 FindWeakestTributeForAi(s32 limit, u32 tribute_for, u32 source, s32 except);
void TributeCard(u32 player, u32 location, u16 source);

/* the player Tributes a monster; `request`: the location that may not be picked, and enum TributeFor in the upper byte */
s32 AskForTribute(u32 player, u16 request, u16 card_location) {
    u16 except = (u8)request;
    u16 tribute_for = HIGH_BYTE(request);
    u32 source = card_location;

    switch (DUEL_FIELD->select.action_step) {
        case 0:
            if (!CountOtherTributableMonsters(player, except, tribute_for, source)) return 1;
            if (player != 0) {
                u32 location = FindWeakestTributeForAi(9999, tribute_for, source, except);

                if (location != LOCATION_NONE) TributeCard(player, location, source);
                return 1;
            }
            AskQuestion(str_select_monster_to_offer_as_a_tribute);
            DUEL_FIELD->select.action_step++;
            return 0;
        case 1:
            if (PickFieldLocation(PICK_MONSTER)) {
                tribute_for = except; /* the same variable, or the code differs */
                if (DUEL_FIELD->select.picked_location != tribute_for) {
                    TributeCard(player, DUEL_FIELD->select.picked_location, source);
                    DUEL_FIELD->select.action_step++;
                } else {
                    PlaySfx(SOUND_ERROR);
                }
            }
            return 0;
    }
    return 1;
}
