#include "global.h"
#include "audio_ids.h"
#include "structs/CardListData.h"
#include "structs/CardListParams.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "game/gfx.h"

void DrawChoicesLeft(void);

/* chooses the entry of the list, or takes the choice back */
void ToggleCardListChoice(struct CardListEntry *entry) {
    u32 count = 1;

    switch (CardListParams.purpose) {
        case LIST_CHOOSE_TRIBUTES:
            count = LOCATION_CARD(entry->location).level;
            break;
        default:
            if (CardListParams.required_count == 1) return;
    }
    if (entry->mark) {
        entry->mark = 0;
        if (CardListParams.chosen_count >= count) CardListParams.chosen_count -= count;
        else CardListParams.chosen_count = 0;
        PlaySfx(SOUND_CANCEL);
    } else {
        if (CardListParams.chosen_count >= CardListParams.required_count) {
            PlaySfx(SOUND_ERROR);
            return;
        }
        entry->mark = 1;
        {
            u32 chosen = CardListParams.chosen_count;
            CardListParams.chosen_count = count + chosen;
        }
        PlaySfx(SOUND_CONFIRM);
    }
    if (CardListParams.chosen_count == 0) FastClearMemory(BG_MAP(3), 0x500);
    DrawChoicesLeft();
}
