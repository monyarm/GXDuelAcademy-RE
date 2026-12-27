#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void CopyWords64(void *dst, const void *src, u32 size);
void DrawCardListEntryText(void *tiles, struct CardListEntry *entry);
void PlaceFirstListNames(void);
void PlaceSecondListNames(void);
void CopyCardListMaps(void);

#define NAME_ROWS    6 /* in VRAM, used in a ring */
#define NAME_TILES   58
#define FIRST_NAMES  (BG_TILE_ADDRESS(2, 0x142))
#define SECOND_NAMES (BG_TILE_ADDRESS(3, 0x9E))

/* the names from the removed row on move up, and the one that comes into view is drawn */
#define MOVE_NAMES(vram)                                                                   \
    for (i = 0; i < NAME_ROWS; i++) {                                                      \
        dst = names[(row + i) % NAME_ROWS];                                                \
        if (i < below) {                                                                   \
            tile = (row + i + 1) % NAME_ROWS;                                              \
            tile *= NAME_TILES;                                                            \
            src = (vram) + tile * 32;                                                      \
        } else {                                                                           \
            tile = (row + i) % NAME_ROWS;                                                  \
            tile *= NAME_TILES;                                                            \
            src = (vram) + tile * 32;                                                      \
        }                                                                                  \
        CopyWords64(dst, src, NAME_TILES * 32);                                            \
    }                                                                                      \
    if (old_top != CardListScreen.scroll[half].top) row = CardListScreen.scroll[half].top; \
    else row = CardListScreen.scroll[half].top + 4;                                        \
    at = list->groups[list->group][row];                                                   \
    entry = &CardListData.lists[half].entries[at];                                         \
    dst = names[(u16)(row % (u32)NAME_ROWS)];                                              \
    DrawCardListEntryText(dst, entry);

/* the list no longer has the entry; old_top: the first row shown before */
void RemoveListRow(u16 half, u16 row, u16 old_top) {
    u8 names[NAME_ROWS][NAME_TILES * 32];
    struct CardListHalf *list = &CardListData.lists[half];
    struct CardListEntry *entry;
    u16 below;
    u8 *vram, *dst, *src;
    s32 i, at, tile;

    if (CardListData.lists[half].group_counts[list->group] == 0) {
        CardListScreen.draw_empty_text(half);
        return;
    }
    if (CardListScreen.scroll[half].drawing_names) {
        CardListScreen.scroll[half].names_drawn = 0;
        return;
    }
    below = 5 - (row - CardListScreen.scroll[half].top);
    if (half == 1) {
        MOVE_NAMES(SECOND_NAMES)
        vram = SECOND_NAMES;
        PlaceSecondListNames();
    } else {
        MOVE_NAMES(FIRST_NAMES)
        PlaceFirstListNames();
        vram = FIRST_NAMES;
    }
    CopyWords64(vram, names, sizeof(names));
    CopyCardListMaps();
}
