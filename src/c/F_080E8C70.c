#include "global.h"
#include "structs/SysState.h"
#include "game/bg.h"
#include "structs/ScreenWork.h"
void ClearSprites(void *map);
void *SetTextCanvas(void *pixels);
void BgResetOffsets(void);
void ResetBgAffine(void);
void FadeScreenToBlack(void);
extern u8 UnkRam_0203B120[], UnkRam_0202B120[];

s32 F_080E8C70(void) {
    FastClearMemory(&VRAM, sizeof(VRAM));
    SysState.unk_174 = 0x1001;
    ResetBgAffine();
#ifdef REGION_JP
    ((void (*)(void))ClearSprites)();
#endif
    ClearSprites(UnkRam_0203B120);
    SetTextCanvas(UnkRam_0202B120);
    BgResetOffsets();
    FadeScreenToBlack();
    REG_DISPCNT = 0;
    REG_BG0CNT = 0x1A00;
    REG_BG1CNT = 0x1B01;
    REG_BG2CNT = 0x9C02;
    REG_BG3CNT = 0x9E03;
    REG_DISPCNT = 0;
    *(u16 *)&PLTT = 15;
    TITLE_SCREEN->unk_14_0 = 0;
    return 1;
}
