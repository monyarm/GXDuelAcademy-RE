#include "global.h"
#include "audio_ids.h"
#include "game/picture_8bpp.h"
#include "structs/SpecialWin.h"
#include "structs/SysState.h"

extern const u8 scene_exodia_head[];
void FastClearMemory(void *dst, s32 size);
void PlayMusic(enum Music);

void LoadExodiaWin(void) {
    REG_DISPCNT = 0;
    SysState.gfx_flags = GFX_SPRITES;
    FastClearMemory(BG_TILE_ADDRESS(3, 0xC0), 0x1400);
    REG_BG0CNT = BGCNT_PRIO(2) | BGCNT_CHARBASE(0) | BGCNT_SCREENBASE(30) | BGCNT_8BPP | BGCNT_REG_64x32;
    REG_BG1CNT = BGCNT_PRIO(3) | BGCNT_CHARBASE(0) | BGCNT_SCREENBASE(29) | BGCNT_8BPP;
    REG_BG2CNT = BGCNT_PRIO(1) | BGCNT_CHARBASE(0) | BGCNT_SCREENBASE(27) | BGCNT_8BPP;
    REG_BG3CNT = BGCNT_PRIO(1) | BGCNT_CHARBASE(0) | BGCNT_SCREENBASE(28) | BGCNT_8BPP;
    LoadPicture8bpp(0, 0, 2, scene_exodia_head, 0, 30);
    *(vu16 *)&PLTT = 0;
    SpecialWinScreen.substep = 0;
    SpecialWinScreen.frames = 0;
    REG_WIN0V = WINDOW_RANGE(0, 160);
    REG_WIN0H = WINDOW_RANGE(0, 240);
    REG_WININ = WINCNT_ALL | WINCNT_BLD;
    REG_WINOUT = 0;
    PlayMusic(MUSIC_EXODIA_WIN);
}
