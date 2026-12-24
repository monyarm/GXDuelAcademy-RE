#include "global.h"

extern const u8 *const exam_ui_tiles_table[];
void CopyData(void *dst, const void *src, u32 size);

/* the mark of right (1) or wrong, 5x5 tiles; its colors start at `color` */
void LoadExamMark(u16 right, u16 *tiles, u16 color, u16 is_obj) {
    const u8 *mark;
    u16 *out;
    u32 i, j;

    if (right == 1) mark = exam_ui_tiles_table[7];
    else mark = exam_ui_tiles_table[8];
    out = tiles;
    for (i = 0; i < 5; i++) {
        CopyData(out, mark, 0x140);
        mark += 0x140;
        if (is_obj == 1) out += 0x200;
        else out += 0xA0;
    }
    if (color) {
        out = tiles;
        for (i = 0; i < 5; i++) {
            for (j = 0; j < 160; j++) *out++ += (u8)color << 8 | (u8)color;
            if (is_obj == 1) out += 0x160;
        }
    }
}
