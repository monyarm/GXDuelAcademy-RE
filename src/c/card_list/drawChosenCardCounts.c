#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

u16 GetCardListCard(u16 list, u16 index);
u16 GetCardLocationInList(u32 list, u32 card);
void DrawHeaderMarks(u32 full, u32 more);
void DrawEntryCounters(u32 entry);
void FastClearMemory(void *dst, u32 size);
void WriteNumberToMap(u16 *map, u32 number, u32 digits, u32 show_zeros);
void CopyCardListMaps(void);

/* the numbers of copies beside the chosen card; a list of cards outside a duel has the copies as `location` */
void DrawChosenCardCounts(u16 list, u16 index) {
    u16 first = 0;
    u16 second = 0;
    u16 count, other;
    struct CardListHalf *half = &CardListData.lists[list];
    struct CardListEntry *entry = &half->entries[index];
    u16 card = GetCardListCard(list, index);
    u16 *map;

    switch (CardListData.screen) {
        case 0:
            first = 1;
            count = entry->location;
            if (count > 99) count = 99;
            break;
        case LIST_SCREEN_DECK_EDITOR:
            switch (half->source) {
                case CARD_LIST_TRUNK:
                    first = 1;
                    count = entry->location;
                    if (count > 99) count = 99;
                    second = 2;
                    other = GetCardLocationInList(OTHER_LIST_OF(list), card);
                    break;
                case CARD_LIST_DECK:
                    other = entry->mark;
                    count = entry->location - other;
                    DrawHeaderMarks(count, other);
                    return;
            }
            break;
        case LIST_SCREEN_SIDE_DECK_EDITOR:
            count = GetCardLocationInList(0, card);
            other = GetCardLocationInList(1, card);
            DrawHeaderMarks(count, other);
            return;
        case LIST_SCREEN_TRUNK_LIST:
            first = 1;
            count = entry->location;
            if (count > 99) count = 99;
            break;
        case LIST_SCREEN_DUEL:
            DrawEntryCounters(index);
            return;
        default:
            return;
    }
    map = &CardListScreen.bg_maps[1][18][6];
    if (first == 0) FastClearMemory(map, 6);
    else {
        *map++ = MAP_TILE(first + 167, 9);
        WriteNumberToMap(map, count, 2, 0);
    }
    map = &CardListScreen.bg_maps[1][19][6];
    if (second == 0) FastClearMemory(map, 6);
    else {
        *map++ = MAP_TILE(second + 167, 9);
        WriteNumberToMap(map, other, 2, 0);
    }
    if (SysState.vblank_callback == NULL) SysState.vblank_callback = CopyCardListMaps;
}
