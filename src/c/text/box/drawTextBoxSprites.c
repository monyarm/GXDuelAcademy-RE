#include "global.h"
#include "game/gfx.h"
#include "game/textbox.h"
#include "structs/SysState.h"

/* the OBJ shape of 1 << tall by 1 << wide tiles, or NO_SHAPE */
extern const u16 obj_shapes_by_size[];
#define NO_SHAPE          0xFFFF
#define SHAPE(tall, wide) (*(obj_shapes_by_size + ((tall) * 4 + (wide))))

/* covers a box made of sprites with OBJs, each as large as fits; x, y: the box's center */
void DrawTextBoxSprites(s32 x, s32 y) {
    struct TextBox *box = SysState.text_box;
    s32 size;
    s32 rows, columns; /* left to cover */
    s32 tall, wide, left, top;

    if (box == NULL || SysState.obj_affine == NULL) return;
    tall = 3;
    rows = box->height;
    top = y + (s8)HIGH_BYTE(box->offset) - rows * 4;
    while (rows > 0) {
        while (rows < 1 << tall) tall--;
        wide = 3;
        columns = box->width;
        left = x + (s8)box->offset - columns * 4;
        while (columns > 0) {
            while (columns < 1 << wide) wide--;
            while (SHAPE(tall, wide) == NO_SHAPE) {
                if (wide > 1) wide--;
                else if (tall > 1) tall--;
                else break;
            }
            if (top + (tall << 3) >= 0 && top < 160)
                AddOamEntry(POSITION((u16)left, top), SHAPE(tall, wide),
                            box->palette << 12 | box->priority << 10 |
                                (box->tile + (box->height - rows) * 32 + box->width - columns));
            size = 1 << wide;
            columns -= size;
            left += size * 8;
        }
        size = 1 << tall;
        rows -= size;
        top += size * 8;
    }
}
