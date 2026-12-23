#include "global.h"
#include "structs/MapMenu.h"
#include "structs/SysState.h"
#include "structs/Unk1C8.h"

u32 F_080BB890(void);
void CopyData(void *dst, const void *src, u32 size);

/* moves the lines of the text box up by `lines` and empties the ones below */
void ScrollTextBoxMap(u32 lines) {
    struct Unk1C8 *dialogue = SysState.unk_1C8;
    u16 *map;
    u32 width, height, row, i;
    u16 palette;
    u8 blank;

    if (dialogue == NULL) return;
    map = (u16 *)(F_080BB890() + (dialogue->unk_10 >> 8) * 64 + 66);
    width = (u8)dialogue->unk_12 - 2;
    height = (dialogue->unk_12 >> 8) - 2;
    palette = *(u16 *)&dialogue->bg >> 8 << 12;
    blank = (dialogue->unk_0 & 6) != 0;
    if (lines == 0 || lines > height) return;
    for (i = 0; i < height - lines; i++) {
        CopyData(map, map + lines * 32, width * 2);
        map += 32;
    }
    for (row = height - lines; row < height; row++) {
        for (i = 0; i < width; i++) *map++ = (*(u16 *)&dialogue->unk_9[3] + blank) | palette;
        map += 32 - width;
    }
}
