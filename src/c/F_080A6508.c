#include "global.h"
#include "structs/MapMenu.h"

extern const u16 *const exam_ui_tiles_table[];
extern const u16 *const exam_ui_palettes_table[];
void F_080A4B80(u16 *dst, const u16 *src, u32 count, u32 level);

/* draws a dimmed row of 5 tiles by 4 with `shade` added to its colors; the picture is chosen by `on` */
void F_080A6508(u16 on, u16 *dst, u16 shade, u16 wide) {
    u16 palette[64];
    const u16 *tiles;
    const u16 *colors;
    u16 *out;
    u32 x, y;

    if (on == 1) tiles = exam_ui_tiles_table[7];
    else tiles = exam_ui_tiles_table[8];
    out = dst;
    if (on == 1) colors = exam_ui_palettes_table[7];
    else colors = exam_ui_palettes_table[8];
    F_080A4B80(palette, colors, 64, 12);
    for (y = 0; y < 5; y++) {
        for (x = 0; x < 160; x++) {
            *out = (u8)palette[(u8)*tiles] | (u8)palette[*tiles >> 8] << 8;
            tiles++;
            out++;
        }
        if (wide == 1) out += 0x160;
    }
    if (shade != 0) {
        out = dst;
        for (y = 0; y < 5; y++) {
            for (x = 0; x < 160; x++) *out++ += (u8)shade << 8 | (u8)shade;
            if (wide == 1) out += 0x160;
        }
    }
}
