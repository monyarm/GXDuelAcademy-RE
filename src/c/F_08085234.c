#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListParams.h"
#include "game/duel.h"

/* empties the entries the card list hands back */
void F_08085234(void) {
    s32 count = CardListParams.required_count;
    s32 i;

    switch ((s32)CardListParams.unk_8_0) {
        case 7:
        case 8:
        case 9:
            count = CardListData.unk_0[0].count;
    }
    for (i = 0; i < count; i++) {
        struct CardListEntry *entry = &CardListParams.unk_4[i];

        entry->location = LOCATION_NONE;
        entry->card = 0;
        entry->unk_0_19 = 0;
    }
}
