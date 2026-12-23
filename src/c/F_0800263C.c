#include "global.h"
#include "structs/TextState.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "structs/CardDetailScreen.h"
#include "structs/SysState.h"
void F_080E3ED8(void *map);
void *SetTextCanvas(void *pixels);
void BgResetOffsets(void);
extern const u16 ui_system_debug_font_pal[];
extern struct
{
    u8 unk_0[0x174];
    u16 unk_174;
} SysStateWord asm("SysState");

void F_0800263C(void) {
    SysStateWord.unk_174 = 33;
    REG_DISPCNT = DISPCNT_OBJ_1D;
    FastClearMemory((u8 *)&VRAM + 0x4000, 0x2000);
    FastClearMemory(&VRAM, 0x2800);
    F_080E3ED8(CardDetailScreen.unk_24);
    SetTextCanvas(CardDetailScreen.text_canvas);
    REG_BG0CNT = 134;
    REG_BG1CNT = 0x4104;
    REG_BG2CNT = 0x407;
    REG_BG3CNT = 0x305;
    BgResetOffsets();
    LoadDataInWordChuncks(&PLTT, ui_system_debug_font_pal, 32);
    LoadDataInWordChuncks(&OBJ_PLTT, ui_system_debug_font_pal, 32);
}
