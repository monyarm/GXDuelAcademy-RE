#include "global.h"
#include "game/gfx.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void DrawRowCopyCounts(void) {
    struct CardListData *data = &CardListData;
    u32 top = CardListScreen.scroll[CardListData.active_list].top;
    s32 rows = 5;
    s32 i;

    if (data->lists[0].group_counts[data->lists[0].group] <= 4)
        rows = data->lists[0].group_counts[data->lists[0].group];
    if (CardListScreen.scroll[0].drawing_names && CardListScreen.scroll[0].names_drawn <= (u32)rows)
        rows = CardListScreen.scroll[0].names_drawn;
    for (i = 0; i < rows; i++) {
        u32 count = data->lists[0].entries[data->lists[0].groups[data->lists[0].group][top + i]].location;

        if (count) AddOamEntry(POSITION(0, i * 16 + 32), 0x40, count * 2 + 0x2D0 | 0x3800);
    }
}
