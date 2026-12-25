#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

void FastClearMemory(void *dst, s32 size);
void CopyCardListMaps(void);

/* the places 1, 2, ... beside the names of a list that is put in order */
void DrawEntryNumbers(void) {
    u16 *map = BG_MAP_CELL(3, 0, 4);
    s32 i;

    FastClearMemory(map, 1024);
    if (!CardListScreen.scroll[CardListData.active_list].as_pictures) {
        for (i = 0; i < 5; i++) {
            s32 at = CardListScreen.scroll[CardListData.active_list].top + i;
            s32 digit = at % 10;

            map[1] = MAP_TILE(digit + 0x2E6, 15);
            map[33] = MAP_TILE(digit + 0x2F0, 15);
            if (at > 8) {
                digit = (at + 1) / 10;
                map[0] = MAP_TILE(digit + 0x2E5, 15);
                map[32] = MAP_TILE(digit + 0x2EF, 15);
            }
            map += 64;
        }
    }
    if (SysState.vblank_callback == NULL) SysState.vblank_callback = CopyCardListMaps;
}
