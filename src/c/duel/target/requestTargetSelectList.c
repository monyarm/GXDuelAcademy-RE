#include "global.h"
#include "game/duel.h"
#include "structs/DuelField.h"

void FlushTargetSelectRequest(void);

/* a list of at most 14 bytes, two in each halfword behind their number */
void RequestTargetSelectList(u32 player, const u8 *list, s32 count) {
    s32 words, i;

    if (count > 14) count = 14;
    words = (count + 1) / 2;
    DUEL_FIELD->select.request_player = player;
    DUEL_FIELD->select.request = REQUEST_EFFECT_ORDER;
    DUEL_FIELD->select.request_args[0] = count;
    for (i = 0; i < words; i++) {
        s32 first = i * 2;
        s32 second = first + 1;

        if (second < count) DUEL_FIELD->select.request_args[i + 1] = HALFWORD(list[first], list[second]);
        else DUEL_FIELD->select.request_args[i + 1] = HALFWORD(list[first], LOCATION_NONE);
    }
    FlushTargetSelectRequest();
}
