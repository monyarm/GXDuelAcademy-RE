#include "global.h"
#include "game/gfx.h"
#include "structs/CardListScreen.h"

void F_080B0D7C(s32 y, s32 x);
void F_080AE5A8(u32, u32 entry, u32 position);

/* draws the box of the sort keys with the pointer at the one chosen */
void F_080ADB9C(void) {
    u16 y = 68;

    F_080AE5A8(2, CardListScreen.unk_1820_10, (CardListScreen.unk_1820_10 * 24 + 36) | 48 << 16);
    F_080B0D7C(CardListScreen.unk_1820_10 * 24 + 23, 67);
    AddOamEntry(SCREEN_POSITION(24, y), OBJ_64x32, OBJ_TILE(0xA0, 1, 3));
    AddOamEntry(SCREEN_POSITION(88, y), OBJ_32x32, OBJ_TILE(0xA8, 1, 3));
    y = 64;
    AddOamEntry(SCREEN_POSITION(16, y), OBJ_8x32, OBJ_TILE(0x20, 1, 4));
    AddOamEntry(SCREEN_POSITION(24, y), OBJ_64x32, OBJ_TILE(0x21, 1, 4));
    AddOamEntry(SCREEN_POSITION(88, y), OBJ_32x32, OBJ_TILE(0x21, 1, 4));
    AddOamEntry(SCREEN_POSITION(120, y), OBJ_8x32, OBJ_TILE(0x2B, 1, 4));
}
