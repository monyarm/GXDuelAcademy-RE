#include "global.h"
#include "structs/TextState.h"

extern s32 font_desc_glyphs[][2];

extern u32 text_60;

extern u32 ui_system_debug_font_pal;

struct Off0
{
    u8 _pad0[8];
    u8 m8;
    u8 _pad1[6];
    u8 m15;
    u8 m16;
};

struct Struct0
{
    u8 _pad0[4];
    s32 field_4;
    u8 field_8;
    u8 _pad1[6];
    u8 field_15;
    u8 field_16;
};

void F_0809C79C(u32 a0, u32 a1) {
    s32 v0;
    int new_var;
    GetTextWidth(&text_60);
    new_var = 125;
    F_080DEE70(28, 2);
    ((struct Off0 *)(&TextState))->m16 = 1 | ((struct Off0 *)(&TextState))->m16;
    v0 = 2 | ((struct Off0 *)(&TextState))->m8;
    {
        v0++;
        v0--;
    }
    ((struct Off0 *)(&TextState))->m8 = v0;
    ((struct Off0 *)(&TextState))->m15 = (-new_var) & ((struct Off0 *)(&TextState))->m15;
    TextState.unk_4 = font_desc_glyphs[((u32)(v0 << 31)) >> 31][((u32)(v0 << 30)) >> 31];
    F_080E03B8(1, 2, 8449, &text_60);
    F_080E03B8(1, 2, 263, &text_60);
    F_080E0EA4((a0 << 5) + ((u32)(&(*((u8(*)[])(u32)&OBJ_VRAM)))), 0);
    F_080E1CBC((a1 << 5) + ((u32)(&(*((u8(*)[])(u32)&OBJ_PLTT)))), &ui_system_debug_font_pal, 32);
    return;
}
