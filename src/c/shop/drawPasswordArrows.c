#include "global.h"
#include "game/gfx.h"
#include "structs/ScreenWork.h"

void AddFlippedOamEntry(u32 position, u16 shape, u16 tile, u32 flip);

/* the arrows above and below the digit to enter, and those left and right of the digits */
void DrawPasswordArrows(void) {
    AddOamEntry((PASSWORD_SCREEN->cursor * 12 + 131) | (63 << 16), OBJ_8x8, OBJ_TILE(0xC6, 1, 4));
    AddFlippedOamEntry((PASSWORD_SCREEN->cursor * 12 + 131) | (87 << 16), OBJ_8x8, OBJ_TILE(0xC6, 1, 4),
                       0x2000);
    AddFlippedOamEntry(SCREEN_POSITION(119, 76), OBJ_8x8, OBJ_TILE(0xC7, 1, 4), 0x1000);
    AddOamEntry(SCREEN_POSITION(225, 76), OBJ_8x8, OBJ_TILE(0xC7, 1, 4));
}
