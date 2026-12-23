#include "global.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "structs/SysState.h"

extern u8 NameEntryCanvas[], UnkRam_0202B120[];
void *SetTextCanvas(void *pixels);
void BgResetOffsets(void);
void FadeScreenToBlack(void);
void F_080E27CC(void);
void ClearSprites(void *map);
void DrawEnglishKeyboard(void);
void F_080A9D9C(void);
void F_080AA280(void);

/* sets up the name entry screen */
void F_080AA43C(void) {
    FadeScreenToBlack();
    FastClearMemory(&VRAM, 0x10000);
    FastClearMemory(&OAM, sizeof(OAM));
    BgResetOffsets();
    FadeScreenToBlack();
    SetTextCanvas(NameEntryCanvas);
    ClearSprites(UnkRam_0202B120);
    F_080E27CC();
    REG_DISPCNT = 0;
    SysState.unk_174 = 1;
    REG_BG0CNT = 7;
    REG_BG1CNT = 0x105;
    REG_BG2CNT = 0x20A;
    REG_BG3CNT = 0x308;
    F_080AA280();
    if (IS_JAPANESE_ROM()) F_080A9D9C();
    else {
        REG_BG3VOFS = 248;
        DrawEnglishKeyboard();
    }
    REG_DISPCNT = DISPCNT_BG0 | DISPCNT_BG1 | DISPCNT_BG2 | DISPCNT_BG3 | DISPCNT_OBJ;
}
