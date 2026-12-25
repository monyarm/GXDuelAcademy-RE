#include "global.h"

extern u32 location_bg_map_table;
extern u32 location_bg_palette_table;
extern s32 location_bg_tiles_table[];

void LoadLocationBackground(u32 a0, u32 a1) {
    s32 *v0;
    s32 *v1;
    s32 *v2;
    v0 = (s32 *)location_bg_tiles_table[a0];
    v1 = (s32 *)((s32 *)&location_bg_map_table)[a0];
    v2 = (s32 *)((s32 *)&location_bg_palette_table)[a0];
    FastClearMemory((u32)&VRAM + 32768, 32);
    LoadDataInWordChuncks((u32)&VRAM + 32800, v0[a1] + 4, *(s32 *)v0[a1]);
    REG_BG3CNT = BGCNT_PRIO(3) | BGCNT_CHARBASE(2) | BGCNT_SCREENBASE(0);
    LoadDataInWordChuncks((u32)&VRAM, v1[a1] + 4, *(s32 *)v1[a1]);
    CopyData((u32)&PLTT, v2[a1], 128 << 1);
    REG_BG3VOFS = 40;
    *(u16 *)((u32)&REG_BG3VOFS - 2) = 60;
    REG_DISPCNT = REG_DISPCNT | 128 << 4;
}
