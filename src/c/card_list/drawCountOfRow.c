#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

void CopyCardListMaps(void);
void WriteNumberToMap(u16 *map, u32 number, u32 digits, u32);

/* the copies of the row's card in the list, at most 99 */
void DrawCountOfRow(u16 row) {
    u32 *entries =
        (u32 *)&CardListData; /* struct CardListEntry: the original shifts the location out by hand */
    u32 count = (u8)(entries[row] >> 11);
    u16 *map;

    count &= 127;
    if (count > 99) count = 99;
    map = &CardListScreen.bg_maps[1][18][6];
    *map++ = 0x90AA;
    WriteNumberToMap(map, count, 2, 0);
    if (SysState.vblank_callback == NULL) SysState.vblank_callback = CopyCardListMaps;
}
