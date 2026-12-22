#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/TargetSelect.h"

/* TargetSelect follows the two duelists; the original addresses it from Duelist */
struct DuelField
{
    struct Duelist duelist[2];
    struct TargetSelect select;
};

/* Ojama Green, Yellow and Black all on the field (one bit each) */
s32 ConditionOjamaDeltaHurricane(struct CardEffectArgs *args) {
    u16 found = 0;
    s32 i;
    for (i = 0; i <= 4; i++) {
        u8 location = ((struct DuelField *)Duelist)->select.unk_0[args->player][i];
        if (location != LOCATION_NONE) {
            u32 slot = location & 0x7F;
            if (!(slot >= 100 && slot <= 126)) {
                switch (card_number_to_id[Duelist[location >> 7].cards[slot].card]) {
                    case CARD_OJAMA_GREEN:
                        found |= 1;
                        break;
                    case CARD_OJAMA_YELLOW:
                        found |= 2;
                        break;
                    case CARD_OJAMA_BLACK:
                        found |= 4;
                        break;
                }
            }
        }
    }
    if (found == 7) return 1;
    return 0;
}
