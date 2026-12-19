#include "global.h"
#include "structs/TextState.h"

extern s32 debug_categories_table[];
extern s32 font_desc_glyphs[];

struct Off0
{
    u8 _pad0[8];
    u8 m8;
};
struct Struct0
{
    u8 _pad0[4];
    s32 field_4;
    u8 field_8;
};
void F_080E7640(u32 a0) {
    s32 v0;
    F_080DEE70(16, 4);
    v0 = -2 & ((struct Off0 *)&TextState)->m8 | 2;
    ((struct Off0 *)&TextState)->m8 = v0;
    TextState.unk_4 = font_desc_glyphs[(u32)(v0 << 30) >> 31];
    F_080E03B8(0, 0, 7, debug_categories_table[a0]);
    F_080E0EA4((u32)&OBJ_VRAM + 12800, 0);
}
