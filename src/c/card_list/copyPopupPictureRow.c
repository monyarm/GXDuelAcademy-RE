#include "global.h"
#include "video.h"
#include "structs/CardListData.h"

#define PALETTE        10
#define PIXELS_PER_ROW (80 * 8 / 2) /* two in a halfword */

extern const u16 card_bitmaps[][80 * 80 / 2];
const u16 *GetCardFieldSpritePtr(const struct CardListEntry *entry);

/* one row of tiles of the picture the popup shows, in its own palette */
void CopyPopupPictureRow(u16 row, const struct CardListEntry *entry) {
    const u16 *pixels;
    u16 *out;
    s32 i;
    s32 count;
    u16 first;

    if (CardListData.screen == LIST_SCREEN_DUEL) pixels = GetCardFieldSpritePtr(entry);
    else pixels = card_bitmaps[entry->card];
    first = row * PIXELS_PER_ROW;
    pixels += first;
    out = (u16 *)OBJ_TILE_ADDRESS(32 + row * 32);
    count = PIXELS_PER_ROW;
    for (i = 0; i <= count - 1; i++) *out++ = *pixels++ + HALFWORD(PALETTE * 16, PALETTE * 16);
}
