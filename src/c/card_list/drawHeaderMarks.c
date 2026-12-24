#include "global.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"
void CopyCardListMaps(void);

/* three marks of the list's header: the first `full` lit, the next `more` half lit, the rest blank */
void DrawHeaderMarks(u16 full, u16 more) {
    u16 *map = &CardListScreen.bg_maps[1][18][6];
    s32 i;

    for (i = 0; i < 3; i++) {
        if (i < full) {
            map[0] = 0x90AA;
            map[32] = 0x90AB;
        } else if (i < full + more) {
            map[0] = 0x90AC;
            map[32] = 0x90AD;
        } else {
            map[0] = 0;
            map[32] = 0;
        }
        map++;
    }
    if (SysState.vblank_callback == NULL) SysState.vblank_callback = CopyCardListMaps;
}
