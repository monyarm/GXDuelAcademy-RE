#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"
u32 CardOfRow(u32 list, u32 row) asm("GetCardListCard");
void CopyCardListMaps(void);
void WriteNumberToMap(u16 *map, u32 number, u32 digits, u32);

/* the copies of the row's card in the trunk, at most 99, above those in the list */
void DrawCopiesOfRow(u16 row) {
    struct CardListEntry *entries = (struct CardListEntry *)&CardListData;
    struct CardListEntry *entry = &entries[row];
    u16 card = CardOfRow(0, row);
    u8 owned = SaveData.cards[card - 1].count;
    u32 count;
    u16 *map;

    if (owned > 99) owned = 99;
    count = entry->location;
    map = &CardListScreen.bg_maps[1][18][6];
    *map++ = 0x90A8;
    WriteNumberToMap(map, owned, 2, 0);
    map += 31;
    *map++ = 0x90A9;
    WriteNumberToMap(map, count, 2, 0);
    if (SysState.vblank_callback == NULL) SysState.vblank_callback = CopyCardListMaps;
}
