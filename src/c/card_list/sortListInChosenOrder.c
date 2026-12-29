#include "global.h"
#include "audio_ids.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void LoadListButton(u32, u32);
void PlaySfx(enum Sound);

s32 SortListInChosenOrder(u16 order) {
    if HAS_BIT (CardListData.sort_order_mask, order) {
        if (CardListScreen.box_choice != order) {
            CardListScreen.box_choice = order;
            LoadListButton(3, CardListScreen.box_choice);
            PlaySfx(SOUND_CURSOR);
        }
        return 1;
    }
    return 0;
}
