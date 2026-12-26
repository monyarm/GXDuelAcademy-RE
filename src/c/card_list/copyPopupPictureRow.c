#include "global.h"
#include "structs/CardListData.h"

extern const u8 card_bitmaps[][80 * 80];
const u8 *GetCardFieldSpritePtr(const struct CardListEntry *entry);

void CopyPopupPictureRow(u16 row, const struct CardListEntry *entry) {
    u16 first;
    s32 i;
    register u16 *to asm("r3");
    register u32 offset asm("r0");
    const u16 *pixels;

    if (CardListData.screen == LIST_SCREEN_DUEL) pixels = (const u16 *)GetCardFieldSpritePtr(entry);
    else pixels = (const u16 *)card_bitmaps[entry->card];
    first = row * 320;
    pixels += first;
    asm("lsl %0, %1, #10" : "=r"(offset) : "r"(row));
    to = (u16 *)((u8 *)OBJ_TILE_ADDRESS(32) + offset);
    for (i = 0; i < 320; i++) {
        *to = *pixels + (10 << 12 | 10 << 4);
        pixels++;
        to++;
    }
}
