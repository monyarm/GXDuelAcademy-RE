#include "global.h"
#include "structs/MapMenu.h"
#include "audio_ids.h"
#include "structs/SysState.h"

extern const u8 scene_exodia_head[];
void F_080841EC(u32, u32, u32, const void *scene, u32, u32);
void FastClearMemory(void *dst, s32 size);
void PlayMusic(u32);

struct ExodiaScreen
{
    u16 unk_0_0:12;
    u32 unk_0_12:8;
    u32 unk_0_20:12;
};
struct ExodiaScreenStep
{
    u16 unk_0;
    u16 unk_2_0:4;
    u16 step:8;
    u16 unk_2_12:4;
};
extern struct ExodiaScreen SpecialWinScreen;

/* sets up the screen of a win by Exodia */
void F_08083970(void) {
    REG_DISPCNT = 0;
    SysState.unk_174 = 1;
    FastClearMemory((u8 *)&VRAM + 0xD800, 0x1400);
    REG_BG0CNT = 0x5E82;
    REG_BG1CNT = 0x1D83;
    REG_BG2CNT = 0x1B81;
    REG_BG3CNT = 0x1C81;
    F_080841EC(0, 0, 2, scene_exodia_head, 0, 30);
    *(vu16 *)&PLTT = 0;
    SpecialWinScreen.unk_0_12 = 0;
    ((struct ExodiaScreenStep *)&SpecialWinScreen)->step = 0;
    REG_WIN0V = 160;
    REG_WIN0H = 240;
    REG_WININ = 63;
    REG_WINOUT = 0;
    PlayMusic(MUSIC_EXODIA_WIN);
}
