#include "global.h"
#include "audio_ids.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

u16 GetCardListCard(u32 list, u32 entry);
void DrawScrollBarCardName(u16 card);
void PlaySfx(u32 sound);

void MoveListScrollBar(u16 entry) {
    struct CardListHalf *list = &CardListData.lists[CardListData.active_list];
    register u16 cur asm("r0");

    if (entry < list->group_counts[list->group]) {
        cur = CardListScreen.scroll_bar_entry;
        if (cur != entry) {
            CardListScreen.scroll_bar_entry = entry;
            DrawScrollBarCardName(
                GetCardListCard(CardListData.active_list, list->groups[list->group][entry]));
            PlaySfx(SOUND_CURSOR);
        }
    }
}
