#include "global.h"
#include "audio_ids.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

u32 GetCardListCard(u32 list, u32 entry);
void DrawScrollBarCardName(u16 card);
void PlaySfx(enum Sound sound);

/* shows the name of the card the scroll bar has come to */
void MoveListScrollBar(u16 entry) {
    struct CardListHalf *list = &CardListData.lists[CardListData.active_list];

    if (entry < list->group_counts[list->group] && CardListScreen.scroll_bar_entry != entry) {
        CardListScreen.scroll_bar_entry = entry;
        DrawScrollBarCardName(GetCardListCard(CardListData.active_list,
                                              list->groups[list->group][CardListScreen.scroll_bar_entry]));
        PlaySfx(SOUND_CURSOR);
    }
}
