#include "global.h"
#include "structs/SysState.h"
#include "game/bg.h"
#include "structs/ScreenWork.h"
void ClearSprites(void *map);
void *SetTextCanvas(void *pixels);
void BgResetOffsets(void);
void ResetBgAffine(void);
void FadeScreenToBlack(void);
extern u8 TitleSprites[], TitleTextCanvas[];

s32 SetUpTitleScreenGraphics(void) {
    FastClearMemory(&VRAM, sizeof(VRAM));
    SysState.gfx_flags = GFX_COPY_BY_CPU | GFX_SPRITES;
    ResetBgAffine();
#if REGION_JP
    ((void (*)(void))ClearSprites)();
#endif
    ClearSprites(TitleSprites);
    SetTextCanvas(TitleTextCanvas);
    BgResetOffsets();
    FadeScreenToBlack();
    REG_DISPCNT = 0;
    REG_BG0CNT = BGCNT_PRIO(0) | BGCNT_CHARBASE(0) | BGCNT_SCREENBASE(26);
    REG_BG1CNT = BGCNT_PRIO(1) | BGCNT_CHARBASE(0) | BGCNT_SCREENBASE(27);
    REG_BG2CNT = BGCNT_PRIO(2) | BGCNT_CHARBASE(0) | BGCNT_SCREENBASE(28) | BGCNT_REG_32x64;
    REG_BG3CNT = BGCNT_PRIO(3) | BGCNT_CHARBASE(0) | BGCNT_SCREENBASE(30) | BGCNT_REG_32x64;
    REG_DISPCNT = 0;
    *BG_COLOR(0) = 15;
    TITLE_SCREEN->day_cycles = 0;
    return 1;
}
