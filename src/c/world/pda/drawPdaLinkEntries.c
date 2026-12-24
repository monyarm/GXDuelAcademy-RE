#include "global.h"
#include "game/gfx.h"
#include "structs/PdaScreen.h"

void Draw24x24Picture(s32 x, s32 y, s32 tile, u16 palette);
u16 SlidePda(u32 a0);

/* the two entries of the PDA's link page, moving into place; 1 once they are */
u16 DrawPdaLinkEntries(void) {
    u16 ready;
    s32 i;

    if (PdaScreen.slide == 3) return 1;
    if (PdaScreen.slide == 1) {
        ready = 1;
        PdaScreen.slide_distance = 0;
    } else ready = SlidePda(15);
    if (PdaScreen.slide_distance <= 14u) {
        for (i = 0; i < 2; i++) {
            s32 x, y;

            if (PdaScreen.slide_distance == 0) {
                x = i * 32 + 148;
                y = 64;
            } else if (PdaScreen.slide_distance <= 3u) {
                x = (u16)(16 - PdaScreen.slide_distance * 4) * (i * 2 - 1) + 164;
                y = 64;
            } else {
                x = 164;
                y = (PdaScreen.slide_distance - 4) * 96 / 11 + 64;
            }
            Draw24x24Picture(x, y, (u16)(i * 3) + 920, 9);
            if (ready && i == PdaScreen.link_entry) {
                AddOamEntry(x - 1 | (y - 1) << 16, OBJ_32x32, OBJ_TILE(0x394, 0, 14));
                AddOamEntry(x | y << 16, OBJ_32x32, OBJ_TILE(0x390, 0, 15));
            } else AddOamEntry(x | y << 16, OBJ_32x32, OBJ_TILE(0x38C, 0, 15));
        }
    }
    return ready;
}
