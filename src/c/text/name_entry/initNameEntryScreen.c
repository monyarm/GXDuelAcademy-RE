#include "global.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "structs/SysState.h"

extern u8 NameEntryCanvas[], NameEntrySprites[];
void *SetTextCanvas(void *pixels);
void BgResetOffsets(void);
void FadeScreenToBlack(void);
void LoadDebugFont(void);
void ClearSprites(void *map);
void DrawEnglishKeyboard(void);
void DrawNameEntryPage(void);
void LoadNameEntryGraphics(void);

void InitNameEntryScreen(void) {
    FadeScreenToBlack();
    FastClearMemory(&VRAM, 0x10000);
    FastClearMemory(&OAM, sizeof(OAM));
    BgResetOffsets();
    FadeScreenToBlack();
    SetTextCanvas(NameEntryCanvas);
    ClearSprites(NameEntrySprites);
    LoadDebugFont();
    REG_DISPCNT = 0;
    SysState.gfx_flags = GFX_SPRITES;
    REG_BG0CNT = BGCNT_PRIO(3) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(0);
    REG_BG1CNT = BGCNT_PRIO(1) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(1);
    REG_BG2CNT = BGCNT_PRIO(2) | BGCNT_CHARBASE(2) | BGCNT_SCREENBASE(2);
    REG_BG3CNT = BGCNT_PRIO(0) | BGCNT_CHARBASE(2) | BGCNT_SCREENBASE(3);
    LoadNameEntryGraphics();
    if (IS_JAPANESE_ROM()) DrawNameEntryPage();
    else {
        REG_BG3VOFS = 248;
        DrawEnglishKeyboard();
    }
    REG_DISPCNT = DISPCNT_BG0 | DISPCNT_BG1 | DISPCNT_BG2 | DISPCNT_BG3 | DISPCNT_OBJ;
}
