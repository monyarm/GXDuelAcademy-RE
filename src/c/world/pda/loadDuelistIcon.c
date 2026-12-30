#include "global.h"
#include "structs/PdaDuelistsScreen.h"

extern const u8 ui_pda_duelist_icons[], ui_pda_duelist_icons_gray[];

/* copies the tiles of a duelist's icon (32x32) in one of its looks, its colors moved up by 32 */
void LoadDuelistIcon(u16 *dst, DuelistIconLook16 look, u16 icon) {
    const u8 *tiles;
    s32 columns;
    s32 y, x;

    switch (look) {
        case ICON_IN_COLOR_CHOSEN:
            tiles = ui_pda_duelist_icons;
            columns = 29;
            tiles += columns * 4 * 256;
            break;
        case ICON_GRAY:
            tiles = ui_pda_duelist_icons_gray;
            columns = 7;
            break;
        case ICON_GRAY_CHOSEN:
            tiles = ui_pda_duelist_icons_gray;
            columns = 7;
            tiles += columns * 4 * 256;
            break;
        default:
            tiles = ui_pda_duelist_icons;
            columns = 29;
            break;
    }
    tiles += icon * 256;
    for (y = 0; y < 4; y++) {
        for (x = 0; x < 128; x++) {
            u8 low = ((const u16 *)tiles)[x];
            u8 high = HIGH_BYTE(((const u16 *)tiles)[x]);
            if (low != 0) low += 32;
            if (high != 0) high += 32;
            dst[x] = high << 8 | low;
        }
        dst += 0x200;
        tiles += columns * 256;
    }
}
