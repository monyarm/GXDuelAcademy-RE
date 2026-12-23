#include "global.h"
#include "structs/MapMenu.h"
#include "game/gfx.h"
#include "game/text.h"

/* draws the text box objects that hold a text: as many of 32 pixels as it needs, then of 16 */
void F_08095688(s32 x, s32 y, const char *text) {
    u16 tile = 0x340;
    s32 count = GetTextWidth(text);
    s32 width = count;
    s32 drawn, i;

    count /= 32;
    if (width % 32) count++;
    drawn = count * 32;
    for (i = 0; i < count; i++) {
        AddOamEntry(x | y << 16, 0x4080, tile);
        x += 32;
        tile += 4;
    }
    if (drawn < width) {
        width -= drawn;
        count = width / 16;
        width &= 15;
        if (width) count++;
        for (i = 0; i < count; i++) {
            AddOamEntry(x | y << 16, 64, tile);
            x += 16;
            tile += 2;
        }
    }
}
