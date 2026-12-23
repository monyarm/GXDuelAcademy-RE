#include "global.h"
#include "game/gfx.h"
#include "structs/SysState.h"

/* draws the tutorial's pointing hand, moving a little: from above, below, the left or the right */
void F_080BAF54(u32 position, u16 direction) {
    u16 shift = (SysState.vblank_count >> 2) % 3u;
    u16 shape;
    u16 tile;

    switch (direction) {
        case 2:
            shape = 0x8080;
            position += 0xFFDFFFF8; /* -8, -32 */
            position -= shift << 16;
            tile = 0x1DA;
            break;
        case 3:
            shape = 0x8080;
            position -= 8;
            position += shift << 16;
            tile = 0x1DC;
            break;
        case 1:
            shape = 0x4080;
            position += 0xFFF7FFE0; /* -32, -8 */
            position -= shift;
            tile = 0x19A;
            break;
        default:
            shape = 0x4080;
            position += 0xFFF80000; /* 0, -8 */
            position += shift;
            tile = 0x15A;
            break;
    }
    AddOamEntry(position, shape, tile | 0x3000);
}
