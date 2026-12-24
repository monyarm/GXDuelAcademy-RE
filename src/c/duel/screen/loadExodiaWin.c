#include "global.h"
#include "audio_ids.h"
#include "structs/SpecialWin.h"
#include "structs/SysState.h"

extern const u8 scene_exodia_head[];
void F_080841EC(u32, u32, u32, const void *scene, u32, u32);
void FastClearMemory(void *dst, s32 size);
void PlayMusic(u32);

/* sets up the screen of a win by Exodia */
void LoadExodiaWin(void) {
    REG_DISPCNT = 0;
    SysState.unk_174 = 1;
    FastClearMemory((u8 *)&VRAM + 0xD800, 0x1400);
    REG_BG0CNT = 0x5E82;
    REG_BG1CNT = 0x1D83;
    REG_BG2CNT = 0x1B81;
    REG_BG3CNT = 0x1C81;
    F_080841EC(0, 0, 2, scene_exodia_head, 0, 30);
    *(vu16 *)&PLTT = 0;
    SpecialWinScreen.substep = 0;
    SpecialWinScreen.frames = 0;
    REG_WIN0V = 160;
    REG_WIN0H = 240;
    REG_WININ = 63;
    REG_WINOUT = 0;
    PlayMusic(MUSIC_EXODIA_WIN);
}
