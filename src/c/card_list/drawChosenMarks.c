#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListParams.h"
#include "structs/CardListScreen.h"

void FastClearMemory(void *dst, u32 size);

#define MARK_TILE MAP_TILE(0x2D8, 15)

/* the 2 x 2 tiles of the mark on a card chosen in the list */
#define DRAW_MARK_IF_CHOSEN(entry) \
    if ((entry)->mark != 0) {      \
        cell[0] = MARK_TILE;       \
        cell[1] = MARK_TILE + 1;   \
        cell[32] = MARK_TILE + 2;  \
        cell[33] = MARK_TILE + 3;  \
    }

/* marks the chosen ones of the cards that the list shows, as names or as pictures */
void DrawChosenMarks(void) {
    struct CardListHalf *list = &CardListData.lists[0];
    s32 count = list->group_counts[list->group];
    u16 *shown = list->groups[list->group];
    u16 *cell = (u16 *)BG_MAP(3);
    s32 row, column;

    cell += 4 * BG_MAP_WIDTH;
    FastClearMemory(cell, 640);
    if (!CardListScreen.scroll[CardListData.active_list].as_pictures) {
        s32 rows = 5;

        if (CardListScreen.scroll[0].drawing_names) {
            if (CardListScreen.scroll[0].names_drawn < (u32)rows) rows = CardListScreen.scroll[0].names_drawn;
            CardListParams.marks_changed = 1;
        }
        for (row = 0; row < rows; row++) {
            s32 at = CardListScreen.scroll[CardListData.active_list].top + row;

            if (at >= count) break;
            DRAW_MARK_IF_CHOSEN(&list->entries[shown[at]]);
            cell += 2 * BG_MAP_WIDTH;
        }
    } else {
        cell++;
        for (row = 0; row < 5; row++) {
            for (column = 0; column < 14; column++) {
                s32 at = CardListScreen.scroll[CardListData.active_list].top + row * 14 + column;

                if (at >= count) return;
                DRAW_MARK_IF_CHOSEN(&list->entries[shown[at]]);
                cell += 2;
            }
            cell += 2 * BG_MAP_WIDTH - 14 * 2;
        }
    }
}
