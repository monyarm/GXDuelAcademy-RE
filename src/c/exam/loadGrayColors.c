#include "global.h"
#include "game/gfx.h"

/* 32 colors from black to white */
void LoadGrayColors(u32 color, u16 is_obj) {
    u16 *out;
    u32 i;

    if (is_obj == 1) out = (u16 *)&OBJ_PLTT + color;
    else out = (u16 *)&PLTT + color;
    for (i = 0; i < 32; i++) *out++ = (i & 31) << 10 | (i & 31) << 5 | (i & 31);
}
